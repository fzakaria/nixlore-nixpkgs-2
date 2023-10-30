From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Mon, 30 Oct 2023 17:33:32 +0000
Message-ID: <257100.rc1376588773@nixpkgs.nixlore.dev>
In-Reply-To: <257100.patch.ede5720a0dde@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.patch.ede5720a0dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1376588773
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/__flake-version-info.nix b/lib/__flake-version-info.nix
> @@ -0,0 +1,17 @@
> +# lib overlay to be used by the nixpkgs & nixpkgs/lib flakes

```suggestion
# This function produces a lib overlay to be used by the nixpkgs & nixpkgs/lib flakes
```

nit: this file has a _function to_ an overlay - not quite an overlay yet.
