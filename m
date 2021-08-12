From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.chess: init at 1.6.1
Date: Thu, 12 Aug 2021 08:18:55 +0000
Message-ID: <133578.rc687492753@nixpkgs.nixlore.dev>
In-Reply-To: <133578@nixpkgs.nixlore.dev>
References: <133578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133578#discussion_r687492753
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-chess/default.nix b/pkgs/development/python-modules/python-chess/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A chess library for Python, with move generation, move validation, and support for common formats.";
> +    homepage = "https://github.com/niklasf/python-chess";
> +    license = licenses.gpl3Plus;

New packages need a maintainer.

```suggestion
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ smancill ];
```
