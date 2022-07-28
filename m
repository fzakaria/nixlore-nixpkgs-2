From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 23:01:47 +0000
Message-ID: <176557.rc932741557@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932741557
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -415,3 +475,120 @@ import ./make-test-python.nix
> [...]
> +Instead of a single derivation, the test framework now returns:
> +
> +```nix
> +{
> +  backend-rest = «derivation /nix/store/…-foo-rest.drv»;
> +  backend-smtp = «derivation /nix/store/…-foo-smtp.drv»;
> +
> +  # make nix-build traverse this attrset

```suggestion
  # make `nix-build` traverse this attribute set to evaluate nested tests
```
