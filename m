From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: devshell for hands-on onboarding
Date: Wed, 21 Apr 2021 14:56:45 +0000
Message-ID: <119966.rc617627629@nixpkgs.nixlore.dev>
In-Reply-To: <119966.patch.4c244841ff0d@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev> <119966.patch.4c244841ff0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966#discussion_r617627629
X-GitHub-Login: edolstra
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

Maybe I misunderstand what this `command` section does, but the `nixpkgs` repo does not follow a standardized formatting yet. So running this command reformats most of `nixpkgs`, which is not desirable at this point.
