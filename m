From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] everforest-gtk-theme: init at 2023.03.20
Date: Fri, 03 May 2024 16:24:18 +0000
Message-ID: <242114.rc1589422139@nixpkgs.nixlore.dev>
In-Reply-To: <242114.r2038528556@nixpkgs.nixlore.dev>
References: <242114@nixpkgs.nixlore.dev> <242114.r2038528556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242114#discussion_r1589422139
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/everforest-gtk/default.nix b/pkgs/data/themes/everforest-gtk/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, stdenvNoCC
> +, fetchFromGitHub
> +, gtk-engine-murrine
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "everforest-gtk";
> +  version = "2023.03.20";

```suggestion
  version = "0-unstable-2023-03-20";
```
