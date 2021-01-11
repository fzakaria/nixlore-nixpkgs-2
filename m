From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.alexdima.copy-relative-path: init at 0.0.2
Date: Mon, 11 Jan 2021 13:05:44 +0000
Message-ID: <109016.rc555032606@nixpkgs.nixlore.dev>
In-Reply-To: <109016.patch.c79031acf86a@nixpkgs.nixlore.dev>
References: <109016@nixpkgs.nixlore.dev> <109016.patch.c79031acf86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109016#discussion_r555032606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -36,6 +36,18 @@ let
> [...]
> +        mktplcRef = {
> +          name = "copy-relative-path";
> +          publisher = "alexdima";
> +          version = "0.0.2";
> +          sha256 = "06g601n9d6wyyiz659w60phgm011gn9jj5fy0gf5wpi2bljk3vcn";
> +        };
> +        meta = {
> +          license = stdenv.lib.licenses.mit;

```suggestion
          license = lib.licenses.mit;
```
