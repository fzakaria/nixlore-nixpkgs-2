From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Fri, 02 Sep 2022 15:33:25 +0000
Message-ID: <189318.rc961803223@nixpkgs.nixlore.dev>
In-Reply-To: <189318.rc961499180@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.rc961499180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r961803223
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -118,6 +118,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  
>  - The `isPowerPC` predicate, found on `platform` attrsets (`hostPlatform`, `buildPlatform`, `targetPlatform`, etc) has been removed in order to reduce confusion.  The predicate was was defined such that it matches only the 32-bit big-endian members of the POWER/PowerPC family, despite having a name which would imply a broader set of systems.  If you were using this predicate, you can replace `foo.isPowerPC` with `(with foo; isPower && is32bit && isBigEndian)`.
>  
> +- `literalExample`, which has been deprecated since 21.11, has been removed.

sure. there's no rush getting rid of that particular bit. would be nice if we could turn usages inside nixpkgs into errors though (same for non-`mdDoc` docstrings)
