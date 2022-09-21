From: "Milo123459" <Milo123459@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: Add auto-updater script
Date: Wed, 21 Sep 2022 15:58:30 +0000
Message-ID: <192265.rc976698893@nixpkgs.nixlore.dev>
In-Reply-To: <192265.rc976695231@nixpkgs.nixlore.dev>
References: <192265@nixpkgs.nixlore.dev> <192265.rc976695231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192265#discussion_r976698893
X-GitHub-Login: Milo123459
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -52,7 +52,7 @@ stdenvNoCC.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://bun.sh";
>      changelog = "https://github.com/Jarred-Sumner/bun/releases/tag/bun-v${version}";
> -    description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";
> +    description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager - all in one";

Not sure, my editor seems to have automatically done that, even when I didn't tell it to.
