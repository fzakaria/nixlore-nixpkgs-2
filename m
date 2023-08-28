From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Mon, 28 Aug 2023 04:16:46 +0000
Message-ID: <250885.rc1306888286@nixpkgs.nixlore.dev>
In-Reply-To: <250885.patch.34c8b0a8e5fb@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.patch.34c8b0a8e5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1306888286
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/README.md b/pkgs/test/nixpkgs-check-by-name/README.md
> @@ -0,0 +1,96 @@
> [...]
> +
> +This program will always be built by Hydra for the `nixpkgs-unstable` channel.
> +This is ensured by having it be added to the `unstable` jobset description in [`pkgs/top-level/release.nix`](../../top-level/release.nix);
> +
> +This allows CI to always fetch the prebuilt program from the (potentially pinned) `nixpkgs-unstable` channel and execute it for PR's, with the following benefits:
> +- It allows the source code for the tool to be checked into Nixpkgs.
> +  This makes contributions easier and hints that the tool is not intended for third-party use.
> +- It allows CI to check PR's even if they cause mass rebuilds.

```suggestion
- It allows CI to check PRs even if they cause mass rebuilds.
```
