From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plantuml-markdown: init at 3.6.2
Date: Fri, 29 Jul 2022 14:36:14 +0000
Message-ID: <183637.rc933338453@nixpkgs.nixlore.dev>
In-Reply-To: <183637.patch.b50b76211f9c@nixpkgs.nixlore.dev>
References: <183637@nixpkgs.nixlore.dev> <183637.patch.b50b76211f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183637#discussion_r933338453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plantuml-markdown/default.nix b/pkgs/development/python-modules/plantuml-markdown/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    pkgs.plantuml
> +    markdown
> +    requests
> +    six
> +  ];
> +
> +  # The package uses a custom script that downloads a certain version of plantuml for testing.
> +  # It also uses the unittest module so failing tests cannot be easily disabled.

```suggestion
```
