From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Vscode extensions updates & additions
Date: Sat, 01 Jan 2022 09:15:54 +0000
Message-ID: <151853.rc777095274@nixpkgs.nixlore.dev>
In-Reply-To: <151853.patch.bd8adc086ac3@nixpkgs.nixlore.dev>
References: <151853@nixpkgs.nixlore.dev> <151853.patch.bd8adc086ac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151853#discussion_r777095274
X-GitHub-Login: bobby285271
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

```suggestion
          description = "Database Client For Visual Studio Code";
```
