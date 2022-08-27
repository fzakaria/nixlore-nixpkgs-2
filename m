From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manga-cli: init at 1.0.5
Date: Sat, 27 Aug 2022 13:24:24 +0000
Message-ID: <188444.rc956582028@nixpkgs.nixlore.dev>
In-Reply-To: <188444.patch.817413c0425d@nixpkgs.nixlore.dev>
References: <188444@nixpkgs.nixlore.dev> <188444.patch.817413c0425d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188444#discussion_r956582028
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/manga-cli/default.nix b/pkgs/tools/misc/manga-cli/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, bash
> +, img2pdf
> +, zathura
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "manga-cli";
> +
> +  version = "1.0.5";

```suggestion
  version = "1.0.5";
```
