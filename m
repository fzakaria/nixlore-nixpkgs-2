From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ansible-doctor: init at 1.2.1
Date: Tue, 22 Mar 2022 17:49:05 +0000
Message-ID: <165289.rc832461311@nixpkgs.nixlore.dev>
In-Reply-To: <165289.patch.0ef218c4a12d@nixpkgs.nixlore.dev>
References: <165289@nixpkgs.nixlore.dev> <165289.patch.0ef218c4a12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165289#discussion_r832461311
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-doctor/default.nix b/pkgs/development/python-modules/ansible-doctor/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    environs
> +    jsonschema
> +    appdirs
> +    ruamel-yaml
> +    anyconfig
> +    nested-lookup
> +  ];
> +

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
