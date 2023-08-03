From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Add `enumAttrs` and `enumWith`
Date: Thu, 03 Aug 2023 14:58:29 +0000
Message-ID: <246939.c1664147793@nixpkgs.nixlore.dev>
In-Reply-To: <246939@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939#issuecomment-1664147793
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, it's even listed on [wiki](https://nixos.wiki/wiki/Declaration), btw:

> apply ('t -> any): A function used to provide an abstraction over the merged result. This function is mostly used when an usual transformation is made of the result.

Now, `enumMap` would be just a nice shortcut for such a case, which is discoverable when searching for regular `enum` in `nix repl`.

```nix
mkOption {
  type = types.enumMap enum;
  ...
}
```
