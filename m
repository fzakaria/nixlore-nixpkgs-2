From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bic: init at 1.0.0
Date: Thu, 08 Jul 2021 22:46:07 +0000
Message-ID: <129678.rc666563477@nixpkgs.nixlore.dev>
In-Reply-To: <129678.patch.26f2495d4012@nixpkgs.nixlore.dev>
References: <129678@nixpkgs.nixlore.dev> <129678.patch.26f2495d4012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129678#discussion_r666563477
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bic/default.nix b/pkgs/development/interpreters/bic/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    description = "A C interpreter and API explorer";
> +    longDescription = ''
> +    bic This a project that allows developers to explore and test C-APIs using a
> +    read eval print loop, also known as a REPL.
> +    '';
> +    license = with lib.licenses; [ gpl2Plus ];
> +    homepage = "https://github.com/hexagonal-sun/bic";
> +    platforms = with lib.platforms; unix;

```suggestion
  meta = with lib; {
    description = "A C interpreter and API explorer";
    longDescription = ''
      bic This a project that allows developers to explore and test C-APIs using a read eval print loop, also known as a REPL.
    '';
    license = with licenses; [ gpl2Plus ];
    homepage = "https://github.com/hexagonal-sun/bic";
    platforms = platforms.unix;
```
