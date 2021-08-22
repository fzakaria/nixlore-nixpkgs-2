From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreleaser: 0.174.2 -> 0.175.0
Date: Sun, 22 Aug 2021 18:15:57 +0000
Message-ID: <135155.rc693537815@nixpkgs.nixlore.dev>
In-Reply-To: <135155.patch.f3df98d8f3b9@nixpkgs.nixlore.dev>
References: <135155@nixpkgs.nixlore.dev> <135155.patch.f3df98d8f3b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135155#discussion_r693537815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/goreleaser/default.nix b/pkgs/tools/misc/goreleaser/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +    sha256 = "sha256-4mdQTcaIIGNZ0pgVNfy3LBtc1te2dpkMA29nAUzg9aE=";
>    };
>  
> -  vendorSha256 = "sha256-P91wi2Fqo9+Yccqoqmsx0IbjSGUpiKIh7uOsgsR9c+0=";
> +  vendorSha256 = "sha256-7I/955dPHV8Rkp6VevkebkZaNtSlbzIsGc8qFjtcMXk=";
>  
>    buildFlagsArray = [
>      "-ldflags="

Someone should update this to use ldflags directly.
