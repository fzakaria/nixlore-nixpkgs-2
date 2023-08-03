From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: add `meta.mainProgram`
Date: Thu, 03 Aug 2023 11:32:47 +0000
Message-ID: <246943.rc1283068293@nixpkgs.nixlore.dev>
In-Reply-To: <246943.rc1283012898@nixpkgs.nixlore.dev>
References: <246943@nixpkgs.nixlore.dev> <246943.rc1283012898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246943#discussion_r1283068293
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat/default.nix b/pkgs/tools/misc/bat/default.nix
> @@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
>  
>    src = fetchFromGitHub {
>      owner = "sharkdp";
> -    repo = pname;
> +    repo = "bat";

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
