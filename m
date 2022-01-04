From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Vscode extensions updates & additions
Date: Tue, 04 Jan 2022 04:18:08 +0000
Message-ID: <151853.rc777817016@nixpkgs.nixlore.dev>
In-Reply-To: <151853.rc777095274@nixpkgs.nixlore.dev>
References: <151853@nixpkgs.nixlore.dev> <151853.rc777095274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151853#discussion_r777817016
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -384,6 +384,20 @@ let
> [...]
> +        mktplcRef = {
> +          name = "vscode-database-client2";
> +          publisher = "cweijan";
> +          version = "4.3.3";
> +          sha256 = "06bj23y5rbpz0lw45p1sxssalgn19iqfqbijw2ym22grm0i9hcby";
> +        };
> +        meta = {
> +          description = " Database Client For Visual Studio Code";

Thanks, addressed
