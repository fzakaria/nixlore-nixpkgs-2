From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: 0.2.0 -> 0.6.0
Date: Thu, 29 Dec 2022 00:45:07 +0000
Message-ID: <208157.rc1058671740@nixpkgs.nixlore.dev>
In-Reply-To: <208157.patch.d34338eaf0db@nixpkgs.nixlore.dev>
References: <208157@nixpkgs.nixlore.dev> <208157.patch.d34338eaf0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208157#discussion_r1058671740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -1,46 +1,63 @@
> [...]
> +
>    meta = with lib; {
>      description = "A markup language for GTK user interface files";
>      homepage = "https://gitlab.gnome.org/jwestman/blueprint-compiler";
>      license = licenses.lgpl3Plus;
> -    maintainers = [ maintainers.ranfdev ];
> +    maintainers = with maintainers; [ benediktbroich ranfdev ];
>      platforms = platforms.all;

```suggestion
    platforms = platforms.unix;
```
