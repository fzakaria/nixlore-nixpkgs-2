From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Fri, 25 Aug 2023 07:23:22 +0000
Message-ID: <250885.rc1305287201@nixpkgs.nixlore.dev>
In-Reply-To: <250885.r1595087574@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.r1595087574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1305287201
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/by-name/README.md b/pkgs/test/by-name/README.md
> @@ -0,0 +1,76 @@
> [...]
> +
> +This directory implements a program to check the validity of the `pkgs/by-name` Nixpkgs directory.
> +Initially according to [RFC 140](https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md), but later revisions may update it.
> +
> +This program will always be built for the `nixpkgs-unstable` channel.
> +This is ensured by having it be added to the `unstable` jobset description in [`pkgs/top-level/release.nix`](../../top-level/release.nix);
> +
> +This allows CI to always fetch the prebuilt program from the `nixpkgs-unstable` channel and execute it for PR's, with these benefits:

```suggestion
This allows CI to always fetch the prebuilt program from the `nixpkgs-unstable` channel and execute it for PR's, with the following benefits:
```
