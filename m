From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.dbaeumer.vscode-eslint: 2.2.6 -> 2.4.0
Date: Wed, 15 Mar 2023 13:50:51 +0000
Message-ID: <221316.rc1137108016@nixpkgs.nixlore.dev>
In-Reply-To: <221316.rc1137099034@nixpkgs.nixlore.dev>
References: <221316@nixpkgs.nixlore.dev> <221316.rc1137099034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221316#discussion_r1137108016
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -753,8 +753,8 @@ let
>          mktplcRef = {
>            name = "vscode-eslint";
>            publisher = "dbaeumer";
> -          version = "2.2.6";
> -          sha256 = "sha256-1yZeyLrXuubhKzobWcd00F/CdU824uJDTkB6qlHkJlQ=";
> +          version = "2.4.0";
> +          sha256 = "02q5g5p2vy7yxm2l89zvlkfx4rkdyzrrjaa97gl5sf6g88k11igc";

With `nix-build /path-to-nixpkgs -A vscode-extensions.dbaeumer.vscode-eslint`, I found `sha256-7MUQJkLPOF3oO0kpmfP3bWbS3aT7J0RF7f74LW55BQs=` on my side.
