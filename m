From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kiwix: fix and update
Date: Sun, 28 Mar 2021 06:10:39 +0000
Message-ID: <117851.rc602837262@nixpkgs.nixlore.dev>
In-Reply-To: <117851.patch.8e304bd0e000@nixpkgs.nixlore.dev>
References: <117851@nixpkgs.nixlore.dev> <117851.patch.8e304bd0e000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117851#discussion_r602837262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zimlib/default.nix b/pkgs/development/libraries/zimlib/default.nix
> @@ -1,23 +1,56 @@
> [...]
>    };
>  
> -  buildInputs = [ lzma ];
> +  nativeBuildInputs = [
> +    meson
> +    cmake
> +    pkg-config
> +    ninja

Do we really need all 4?
