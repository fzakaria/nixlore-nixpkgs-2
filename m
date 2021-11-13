From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document how to leverages packages with extensions.
Date: Sat, 13 Nov 2021 14:35:41 +0000
Message-ID: <145011.rc748729593@nixpkgs.nixlore.dev>
In-Reply-To: <145011.patch.b049dd2bb29d@nixpkgs.nixlore.dev>
References: <145011@nixpkgs.nixlore.dev> <145011.patch.b049dd2bb29d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145011#discussion_r748729593
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/customizing-packages.section.md b/nixos/doc/manual/configuration/customizing-packages.section.md
> @@ -12,6 +12,31 @@ Unfortunately, Nixpkgs currently lacks a way to query available
> [...]
> +Examples include:
> +- [`python39Packages.requests`](https://search.nixos.org/packages/query=python39Packages.requests)
> +- [`passExtensions.pass-otp`](https://search.nixos.org/packages/query=passExtensions.pass-otp)
> +
> +You can use them like this:
> +```nix
> +environment.systemPackages = with pkgs; [
> +  tree

```suggestion
```
