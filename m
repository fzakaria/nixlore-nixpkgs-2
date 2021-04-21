From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: devshell for hands-on onboarding
Date: Wed, 21 Apr 2021 23:01:44 +0000
Message-ID: <119966.rc617948302@nixpkgs.nixlore.dev>
In-Reply-To: <119966.rc617627629@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev> <119966.rc617627629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966#discussion_r617948302
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/devshell.toml b/devshell.toml
> @@ -0,0 +1,19 @@
> [...]
> +  "nixpkgs-fmt",
> +]
> +
> +[[commands]]
> +name = "fmt"
> +help = "Check Nix formatting"
> +category = "linters"
> +command = "nixpkgs-fmt ${@} ."

Oh sry, havn't seen those comments on the celphone github app at first.

Indeed!

The idea is to quickly format a _subtree_. Eg.:

```
$ cd pkgs/applications/mynewpackge/
$ fmt
```
