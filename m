From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.relation-algebra: init
Date: Mon, 10 May 2021 02:47:45 +0000
Message-ID: <122362.rc629018773@nixpkgs.nixlore.dev>
In-Reply-To: <122362.patch.b140a82996bf@nixpkgs.nixlore.dev>
References: <122362@nixpkgs.nixlore.dev> <122362.patch.b140a82996bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122362#discussion_r629018773
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/aac-tactics/default.nix b/pkgs/development/coq-modules/aac-tactics/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  release."8.13.0".rev = "v8.13.0";
> +  release."8.12.0".rev = "v8.12.0";
> +  release."8.11.0".rev = "v8.11.0";
> +  release."8.10.0".rev = "v8.10.0";
> +  release."8.9.0".rev = "v8.9.0";
> +  release."8.8.0".rev = "v8.8.0";
> +  release."8.6.0".rev = "v8.6.0";
> +  release."8.5.0".rev = "v8.5.0";

Please use `releaseRev = v: "v${v}";` instead
