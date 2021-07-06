From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Tue, 06 Jul 2021 20:40:40 +0000
Message-ID: <128889.rc664864008@nixpkgs.nixlore.dev>
In-Reply-To: <128889.rc664668759@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev> <128889.rc664668759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#discussion_r664864008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  autoPatchelfHook,
> +  cmake,
> +  tbb,
> +  llvmPackages_latest,
> +  xxHash,
> +  zlib,
> +  openssl,
> +}:

That is not opinionated, this is the default style for nixpkgs and it is the style that would be written down.
