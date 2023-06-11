From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gendef: init at 11.0.1
Date: Sun, 11 Jun 2023 23:16:49 +0000
Message-ID: <237248.rc1225951521@nixpkgs.nixlore.dev>
In-Reply-To: <237248.patch.1455ac537778@nixpkgs.nixlore.dev>
References: <237248@nixpkgs.nixlore.dev> <237248.patch.1455ac537778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237248#discussion_r1225951521
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gendef/default.nix b/pkgs/development/tools/gendef/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "gendef tool from mingw-w64";
> +    homepage = "https://sourceforge.net/p/mingw-w64/wiki2/gendef/";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ hughobrien ];
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "A tool which generate def files from DLLs";
    homepage = "https://sourceforge.net/p/mingw-w64/wiki2/gendef/";
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ hughobrien ];
    platforms = lib.platforms.linux;
  };
```
