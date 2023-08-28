From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Mon, 28 Aug 2023 04:12:00 +0000
Message-ID: <250885.rc1306886614@nixpkgs.nixlore.dev>
In-Reply-To: <250885.patch.34c8b0a8e5fb@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.patch.34c8b0a8e5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1306886614
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/README.md b/pkgs/test/nixpkgs-check-by-name/README.md
> @@ -0,0 +1,96 @@
> [...]
> +This is part of the implementation of [RFC 140](https://github.com/NixOS/rfcs/pull/140).
> +
> +## API
> +
> +This API may be changed over time if the CI making use of it is adjusted to deal with the change appropriately, see [Hydra builds](#hydra-builds).
> +
> +- Arguments:
> +  - `<NIXPKGS>`: The path to the Nixpkgs to check

`NIXPKGS` hasn't been defined yet.

I suppose it's just a positional argument.
```suggestion
- Command line: `nixpkgs-check-by-name <NIXPKGS>`
- Arguments:
  - `<NIXPKGS>`: The path to the Nixpkgs to check
```
