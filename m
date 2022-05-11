From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Misc
Date: Wed, 11 May 2022 10:27:39 +0000
Message-ID: <172276.rc870136087@nixpkgs.nixlore.dev>
In-Reply-To: <172276.rc869099332@nixpkgs.nixlore.dev>
References: <172276@nixpkgs.nixlore.dev> <172276.rc869099332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172276#discussion_r870136087
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/yex-lang/default.nix b/pkgs/development/interpreters/yex-lang/default.nix
> @@ -1,21 +1,25 @@
> [...]
> +, rustPlatform
> +, fetchFromGitHub
> +}:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "yex-lang";
> -  version = "unstable-2021-12-25";
> +  version = "0.pre+date=2022-05-10";

Since it's still in discussion should it actually be used in nixpkgs already?
Does this play nicely with repology as it is currently?
