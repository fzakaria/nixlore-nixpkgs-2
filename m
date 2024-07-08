From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fluent-pygments: init at 1.0
Date: Mon, 08 Jul 2024 15:43:39 +0000
Message-ID: <255937.rc1668881284@nixpkgs.nixlore.dev>
In-Reply-To: <255937.patch.feab5ab43a0f@nixpkgs.nixlore.dev>
References: <255937@nixpkgs.nixlore.dev> <255937.patch.feab5ab43a0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255937#discussion_r1668881284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fluent/fluent-runtime.nix b/pkgs/development/python-modules/python-fluent/fluent-runtime.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pythonImportsCheck = [
> +    "fluent.runtime"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/projectfluent/python-fluent/blob/${tag}/fluent.runtime/CHANGELOG.rst";
> +    description = "Localization library for expressive translations";
> +    downloadPage = "https://github.com/projectfluent/python-fluent/releases/tag/${tag}";

```suggestion
    changelog = "https://github.com/projectfluent/python-fluent/blob/${src.rev}/fluent.runtime/CHANGELOG.rst";
    description = "Localization library for expressive translations";
    downloadPage = "https://github.com/projectfluent/python-fluent/releases/tag/${src.rev}";
```
