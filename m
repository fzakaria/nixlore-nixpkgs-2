From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.dbaeumer.vscode-eslint: 2.2.6 -> 2.4.0
Date: Wed, 15 Mar 2023 14:04:06 +0000
Message-ID: <221316.rc1137131704@nixpkgs.nixlore.dev>
In-Reply-To: <221316.rc1137099034@nixpkgs.nixlore.dev>
References: <221316@nixpkgs.nixlore.dev> <221316.rc1137099034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221316#discussion_r1137131704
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

Yes, I think "SRI hashes" is preferred according to https://nixos.wiki/wiki/Nix_Hash#Usage
