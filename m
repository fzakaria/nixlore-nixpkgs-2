From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Misc
Date: Wed, 11 May 2022 01:51:39 +0000
Message-ID: <172276.rc869803075@nixpkgs.nixlore.dev>
In-Reply-To: <172276.rc869099332@nixpkgs.nixlore.dev>
References: <172276@nixpkgs.nixlore.dev> <172276.rc869099332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172276#discussion_r869803075
X-GitHub-Login: AndersonTorres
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

I am promoting my own RFC:

https://github.com/NixOS/rfcs/pull/107
