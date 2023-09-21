From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib.lists.foldl'`: Make stricter, tests and docs
Date: Thu, 21 Sep 2023 19:42:08 +0000
Message-ID: <256544.rc1333526276@nixpkgs.nixlore.dev>
In-Reply-To: <256544.patch.dd72ff27f783@nixpkgs.nixlore.dev>
References: <256544@nixpkgs.nixlore.dev> <256544.patch.dd72ff27f783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256544#discussion_r1333526276
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -219,6 +219,9 @@
>  
>  - `networking.networkmanager.firewallBackend` was removed as NixOS is now using iptables-nftables-compat even when using iptables, therefore Networkmanager now uses the nftables backend unconditionally.
>  
> +- [`lib.lists.foldl'`](https://nixos.org/manual/nixpkgs/stable#function-library-lib.lists.foldl-prime) now always evaluates the initial accumulator argument before starting the iteration.

```suggestion
- [`lib.lists.foldl'`](https://nixos.org/manual/nixpkgs/stable#function-library-lib.lists.foldl-prime) now always evaluates the initial accumulator first.
```
