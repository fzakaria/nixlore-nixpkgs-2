From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] femtolisp: init at 2023-07-12
Date: Thu, 13 Jul 2023 03:07:58 +0000
Message-ID: <243160.rc1261927176@nixpkgs.nixlore.dev>
In-Reply-To: <243160.patch.7f150e001643@nixpkgs.nixlore.dev>
References: <243160@nixpkgs.nixlore.dev> <243160.patch.7f150e001643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243160#discussion_r1261927176
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/femtolisp/default.nix b/pkgs/development/interpreters/femtolisp/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A compact interpreter for a minimal lisp/scheme dialect.";
> +    homepage = "https://git.sr.ht/~ft/femtolisp";
> +    license = with licenses; [ mit bsd3 ];
> +    maintainers = with maintainers; [ moody ];
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "A compact interpreter for a minimal lisp/scheme dialect.";
    homepage = "https://git.sr.ht/~ft/femtolisp";
    license = with lib.licenses; [ mit bsd3 ];
    maintainers = with lib.maintainers; [ moody ];
    platforms = lib.platforms.unix;
  };
```
