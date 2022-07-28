From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 22:36:34 +0000
Message-ID: <176557.rc932730526@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932730526
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -415,3 +475,120 @@ import ./make-test-python.nix
> [...]
> +
> +While you could roll your own solution with `mapAttrs`, this is actually
> +non-trivial because of the requirements imposed by `nix-build`, hydra and
> +`passthru.tests`. So instead, we recommend to use the `matrix` test options that
> +take care of this for you.
> +
> +These options work by duplicating the entire test module configuration below
> +the `matrix.<decision>.choice.<choice>.module` options.

How does order matter here?
