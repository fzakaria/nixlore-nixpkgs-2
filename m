From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Mon, 28 Aug 2023 04:16:30 +0000
Message-ID: <250885.rc1306888190@nixpkgs.nixlore.dev>
In-Reply-To: <250885.patch.34c8b0a8e5fb@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.patch.34c8b0a8e5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1306888190
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/README.md b/pkgs/test/nixpkgs-check-by-name/README.md
> @@ -0,0 +1,96 @@
> [...]
> +  The default is expecting an empty standard output.
> +
> +## Hydra builds
> +
> +This program will always be built by Hydra for the `nixpkgs-unstable` channel.
> +This is ensured by having it be added to the `unstable` jobset description in [`pkgs/top-level/release.nix`](../../top-level/release.nix);
> +
> +This allows CI to always fetch the prebuilt program from the (potentially pinned) `nixpkgs-unstable` channel and execute it for PR's, with the following benefits:

```suggestion
This allows CI to always fetch the prebuilt program from the (potentially pinned) `nixpkgs-unstable` channel and execute it for PRs, with the following benefits:
```

General rule I think. Also how GitHub docs do it. https://docs.github.com/en/search?query=prs
