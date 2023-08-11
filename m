From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilex: init at 2.200
Date: Fri, 11 Aug 2023 11:11:51 +0000
Message-ID: <241666.rc1291214958@nixpkgs.nixlore.dev>
In-Reply-To: <241666.patch.cc81b16847d2@nixpkgs.nixlore.dev>
References: <241666@nixpkgs.nixlore.dev> <241666.patch.cc81b16847d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241666#discussion_r1291214958
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/lilex/default.nix b/pkgs/data/fonts/lilex/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +      Lilex is the modern programming font containing a set of ligatures for
> +      common programming multi-character combinations.
> +    '';
> +    homepage = "https://github.com/mishamyrt/Lilex";
> +
> +    license = lib.licenses.ofl;
> +    maintainers = with lib.maintainers; [ chriscoffee ];
> +    platforms = with lib.platforms; all;

```suggestion
    platforms = lib.platforms.all;
```
