From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Misc
Date: Tue, 10 May 2022 10:56:02 +0000
Message-ID: <172276.rc869099332@nixpkgs.nixlore.dev>
In-Reply-To: <172276.patch.3d195260adae@nixpkgs.nixlore.dev>
References: <172276@nixpkgs.nixlore.dev> <172276.patch.3d195260adae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172276#discussion_r869099332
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

what is this version formatting? I've not seen it before
