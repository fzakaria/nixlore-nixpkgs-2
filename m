From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 22:30:13 +0000
Message-ID: <176557.rc932727733@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932727733
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -34,7 +37,65 @@ when switching between consoles, and so on. An interesting multi-node test is
> [...]
> +nixos-lib.runTest {
> +  imports = [ ./test.nix ];
> +  hostPkgs = pkgs;  # the Nixpkgs package set used outside the VMs
> +  defaults.services.foo.package = mypkg;
> +}
> +```
> +
> +`runTest` returns a derivation that runs the test, or an attrset tree of such derivations.

```suggestion
`runTest` returns a derivation that runs the test, or an tree of attribute sets containing such derivations.
```
