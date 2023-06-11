From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: init at 12.2.0
Date: Sun, 11 Jun 2023 23:04:51 +0000
Message-ID: <237151.rc1225949276@nixpkgs.nixlore.dev>
In-Reply-To: <237151.patch.0eb5ca0a1e94@nixpkgs.nixlore.dev>
References: <237151@nixpkgs.nixlore.dev> <237151.patch.0eb5ca0a1e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237151#discussion_r1225949276
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/djgpp/default.nix b/pkgs/development/compilers/djgpp/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "DJ's GNU Programming Platform (djgpp) is a software development suite for Intel 80386-level and above, IBM PC compatibles which supports DOS operating systems";
> +    homepage = "https://www.delorie.com/djgpp/";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ hughobrien ];
> +    platforms = platforms.linux;

```suggestion
    license = lib.licenses.gpl2Plus;
    maintainers = with lib.maintainers; [ hughobrien ];
    platforms = lib.platforms.linux;
```
