From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymdown-extensions: init at 9.1
Date: Mon, 24 Jan 2022 13:54:05 +0000
Message-ID: <156328.rc790764430@nixpkgs.nixlore.dev>
In-Reply-To: <156328.patch.d54a7e72a68d@nixpkgs.nixlore.dev>
References: <156328@nixpkgs.nixlore.dev> <156328.patch.d54a7e72a68d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156328#discussion_r790764430
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymdown-extensions/default.nix b/pkgs/development/python-modules/pymdown-extensions/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    pytestCheckHook
> +    pyyaml
> +  ];
> +
> +  pythonImportsCheck = map (ext: "pymdownx.${ext}") extensions;
> +
> +  meta = with lib; {
> +    description = "Extensions for Python Markdown.";

```suggestion
    description = "Extensions for Python Markdown";
```
