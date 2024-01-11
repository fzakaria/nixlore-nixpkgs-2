From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: merge equal packages using `outPath` attribute
Date: Thu, 11 Jan 2024 16:37:11 +0000
Message-ID: <223064.c1887543534@nixpkgs.nixlore.dev>
In-Reply-To: <223064@nixpkgs.nixlore.dev>
References: <223064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223064#issuecomment-1887543534
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in #255086.

Doesn't the merging happen after the coercion to this structure?

```nix
  {
    enable = true;
    package = pkgs.acl;
    outputs = {
      bin = true;
      man = true;
    };
  }
```

EDIT: I suppose you mean it's evidence that such differences are indeed relevant; not a concrete instance where it's necessary to have merging by `outPath`. (and so we agree)
