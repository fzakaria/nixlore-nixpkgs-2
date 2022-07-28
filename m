From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 22:22:34 +0000
Message-ID: <176557.rc932724240@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932724240
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -34,7 +37,65 @@ when switching between consoles, and so on. An interesting multi-node test is
> [...]
> +
> +Tests that are part of NixOS are added to [`nixos/tests/all-tests.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/all-tests.nix).
> +
> +```nix
> +  hostname = runTest ./hostname.nix;
> +```
> +
> +Overrides can be added by defining an anonymous module in `all-tests.nix`.

```suggestion
Overrides can be added by defining an anonymous module in `all-tests.nix` and passing it to `runTest`.
```
