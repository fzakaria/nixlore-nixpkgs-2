From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make extender available on self-references
Date: Fri, 20 Jan 2023 00:02:01 +0000
Message-ID: <210976.r1262803261@nixpkgs.nixlore.dev>
In-Reply-To: <210976@nixpkgs.nixlore.dev>
References: <210976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210976#pullrequestreview-1262803261
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is useful beyond `lib.extend` and fits the pattern of `mkDerivation`

```nix
mkDerivation (self: { passthru.xyz = self.overrideAttrs foo; })
```

Reviewed-by: roberth <roberth@users.noreply.github.com>
