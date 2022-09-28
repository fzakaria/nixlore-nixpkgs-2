From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pysolfc: 2.6.4 -> 2.16.0
Date: Wed, 28 Sep 2022 09:21:14 +0000
Message-ID: <193284.rc982162852@nixpkgs.nixlore.dev>
In-Reply-To: <193284.patch.da4cf04fad81@nixpkgs.nixlore.dev>
References: <193284@nixpkgs.nixlore.dev> <193284.patch.da4cf04fad81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193284#discussion_r982162852
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pysolfc/default.nix b/pkgs/games/pysolfc/default.nix
> @@ -3,20 +3,21 @@
> [...]
> +    url = "https://versaweb.dl.sourceforge.net/project/pysolfc/PySolFC-Cardsets/PySolFC-Cardsets-2.1/PySolFC-Cardsets-2.1.tar.bz2";
> +    sha256 = "sha256-0ji6jY7zJFaaaJdInaULKUou+u934RMzYjxVDGVHbE0=";
>    };
>  
>    propagatedBuildInputs = with python3Packages; [
> -    tkinter six random2
> +    tkinter six random2 configobj
> +    pysol_cards attrs pycotap

```suggestion
    pysol-cards attrs pycotap
```
