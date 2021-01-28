From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre 4.23.0 -> 5.10.1
Date: Thu, 28 Jan 2021 21:59:13 +0000
Message-ID: <106550.rc566435664@nixpkgs.nixlore.dev>
In-Reply-To: <106550.rc566098240@nixpkgs.nixlore.dev>
References: <106550@nixpkgs.nixlore.dev> <106550.rc566098240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106550#discussion_r566435664
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt-builder/default.nix b/pkgs/development/python-modules/pyqt-builder/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    pname = "PyQt-builder";
> +    inherit version;
> +    sha256 = "0g51yak53zzjs4gpq65i01cmpz7w8cjny9wfyxlgr2vi0wag107v";
> +  };
> +
> +  meta = with lib; {
> +    description = "PEP 517 compliant build system for PyQt";
> +    homepage    = "https://pypi.org/project/PyQt-builder/";

I'd assume they're talking about the alignment (where the equal signs are all lined up).
