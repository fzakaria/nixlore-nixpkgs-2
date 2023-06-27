From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad-unstable: 2023-04-14 -> 2023-06-24
Date: Tue, 27 Jun 2023 06:05:46 +0000
Message-ID: <232600.rc1243183966@nixpkgs.nixlore.dev>
In-Reply-To: <232600.rc1242098928@nixpkgs.nixlore.dev>
References: <232600@nixpkgs.nixlore.dev> <232600.rc1242098928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232600#discussion_r1243183966
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-image-diff/default.nix b/pkgs/development/python-modules/pytest-image-diff/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "Apkawa";
> +    repo = "pytest-image-diff";
> +    rev = "v${version}";
> +    hash = "sha256-7GBwxm0YQNN/Gq1yyBIxCEYbM7hmOFa9kUsfbBKQtBQ=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pytest

woeps, seems like propagating it was a good idea after all, KiCad's test phase needs it xD
