From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argc: 1.3.0 -> 1.4.0
Date: Wed, 07 Jun 2023 14:01:01 +0000
Message-ID: <236374.rc1221654937@nixpkgs.nixlore.dev>
In-Reply-To: <236374.patch.26dd98dcf85f@nixpkgs.nixlore.dev>
References: <236374@nixpkgs.nixlore.dev> <236374.patch.26dd98dcf85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236374#discussion_r1221654937
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/argc/default.nix b/pkgs/development/tools/argc/default.nix
> @@ -6,16 +6,16 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "argc";
> -  version = "1.3.0";
> +  version = "1.4.0";
>  
>    src = fetchFromGitHub {
>      owner = "sigoden";
>      repo = pname;

Apparently, using `pname` here is not advised. It's better to use the name `argc`.
