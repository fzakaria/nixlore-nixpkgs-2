From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: 1.0.0 -> 1.0.3
Date: Tue, 01 Nov 2022 11:40:03 +0000
Message-ID: <198054.rc1010338661@nixpkgs.nixlore.dev>
In-Reply-To: <198054.patch.a87f7b698b25@nixpkgs.nixlore.dev>
References: <198054@nixpkgs.nixlore.dev> <198054.patch.a87f7b698b25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198054#discussion_r1010338661
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -25,7 +25,7 @@ let
>    filename = if stdenv.isDarwin then "Obsidian-${version}-universal.dmg" else "obsidian-${version}.tar.gz";
>    src = fetchurl {
>      url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/${filename}";
> -    sha256 = if stdenv.isDarwin then "sha256-KVWqdXzbQT93Dj4yesdnfFwAdYin1vfpPsj/ur1AGA0=" else "sha256-H1Cl9SBz/mwN8gezFkcV4KxI7+xVjQV2AtyLKyjVpI8=";
> +    sha256 = if stdenv.isDarwin then "sha256-MpQk5g4184ZkCAjLU5Ug0ReWgVADskS1QuMcnPdNofs=" else "sha256-MpQk5g4184ZkCAjLU5Ug0ReWgVADskS1QuMcnPdNofs=";

Why is the darwin hash same as the linux hash? Can you try again by using `nix-prefetch-url <url>`?
