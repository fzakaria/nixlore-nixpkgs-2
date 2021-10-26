From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simple_di: init at 0.1.2
Date: Tue, 26 Oct 2021 02:18:59 +0000
Message-ID: <142910.rc736091028@nixpkgs.nixlore.dev>
In-Reply-To: <142910.patch.c56ac665925b@nixpkgs.nixlore.dev>
References: <142910@nixpkgs.nixlore.dev> <142910.patch.c56ac665925b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142910#discussion_r736091028
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simple_di/default.nix b/pkgs/development/python-modules/simple_di/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    setuptools
> +    typing-extensions
> +  ] ++ lib.optional (pythonOlder "3.7") [
> +    dataclasses
> +  ];
> +
> +  meta = {
> +    description = "simple dependency injection library";

Start descriptions with an uppercase.
```suggestion
    description = "Simple dependency injection library";
```
