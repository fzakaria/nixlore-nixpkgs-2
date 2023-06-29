From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gex: 0.3.3 -> 0.3.8
Date: Thu, 29 Jun 2023 11:51:49 +0000
Message-ID: <225549.rc1246514783@nixpkgs.nixlore.dev>
In-Reply-To: <225549.patch.5333f7757478@nixpkgs.nixlore.dev>
References: <225549@nixpkgs.nixlore.dev> <225549.patch.5333f7757478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225549#discussion_r1246514783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gex/default.nix b/pkgs/applications/version-management/gex/default.nix
> @@ -2,25 +2,32 @@
>  , stdenv
>  , rustPlatform
>  , fetchFromGitHub
> +, pkg-config
> +, openssl
> +# waiting on gex to update to libgit2-sys >= 0.15

thats in the next release
