From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-accounting: init at 10.0.12
Date: Sun, 21 Aug 2022 01:32:50 +0000
Message-ID: <179112.rc950770606@nixpkgs.nixlore.dev>
In-Reply-To: <179112.patch.fab54f268a8b@nixpkgs.nixlore.dev>
References: <179112@nixpkgs.nixlore.dev> <179112.patch.fab54f268a8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179112#discussion_r950770606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/banana-accounting/default.nix b/pkgs/applications/office/banana-accounting/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  version = "10.0.12";
> +
> +  srcs = fetchurl {
> +    url = "https://www.banana.ch/accounting/files/bananaplus/exe/bananaplus.tgz";
> +    hash = "sha256-Xs7K/Z6qM1fKKfYMkwAGznNR0Kt/gY7qTr8ZOriIdYw=";
> +  };
> +
> +  sourceRoot = "./";

```suggestion
  sourceRoot = ".";
```
