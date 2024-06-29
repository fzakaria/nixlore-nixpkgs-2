From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fluent-pygments: init at 1.0
Date: Sat, 29 Jun 2024 04:42:16 +0000
Message-ID: <255937.rc1659545475@nixpkgs.nixlore.dev>
In-Reply-To: <255937.patch.0f861fa4c2c9@nixpkgs.nixlore.dev>
References: <255937@nixpkgs.nixlore.dev> <255937.patch.0f861fa4c2c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255937#discussion_r1659545475
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fluent/fluent-pygments.nix b/pkgs/development/python-modules/python-fluent/fluent-pygments.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "fluent.pygments"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/projectfluent/python-fluent/blob/main/fluent.pygments/CHANGELOG.rst";
> +    description = "A plugin for pygments to add syntax highlighting of Fluent files in Sphinx";

```suggestion
    description = "Plugin for pygments to add syntax highlighting of Fluent files in Sphinx";
```
