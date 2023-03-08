From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add: lib.foldlAttrs
Date: Wed, 08 Mar 2023 14:45:05 +0000
Message-ID: <218776.rc1129551672@nixpkgs.nixlore.dev>
In-Reply-To: <218776.patch.15a8d05ba592@nixpkgs.nixlore.dev>
References: <218776@nixpkgs.nixlore.dev> <218776.patch.15a8d05ba592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218776#discussion_r1129551672
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -333,6 +333,66 @@ rec {
> [...]
> +        (_: _: v: v)
> +        (throw "accumulator not needed")
> +        { z = 3; a = 2; };
> +      ->
> +        3
> +
> +      The accumulator doesnt have to be an attrset.
> +      It can be as trivial as being just a number or string

```suggestion
      It can be as simple as a number or string.
```
