From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bic: init at 1.0.0
Date: Tue, 20 Jul 2021 21:58:26 +0000
Message-ID: <129678.rc673521399@nixpkgs.nixlore.dev>
In-Reply-To: <129678.patch.26f2495d4012@nixpkgs.nixlore.dev>
References: <129678@nixpkgs.nixlore.dev> <129678.patch.26f2495d4012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129678#discussion_r673521399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bic/default.nix b/pkgs/development/interpreters/bic/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    flex
> +  ];
> +
> +  meta = with lib; {
> +    description = "A C interpreter and API explorer";
> +    longDescription = ''
> +    bic This a project that allows developers to explore and test C-APIs using a
> +    read eval print loop, also known as a REPL.

```suggestion
    longDescription = ''
      bic This a project that allows developers to explore and test C-APIs using a
      read eval print loop, also known as a REPL.
```
