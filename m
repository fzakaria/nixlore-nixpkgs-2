From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fheroes2: 0.9.19 -> 0.9.20
Date: Tue, 11 Oct 2022 19:49:10 +0000
Message-ID: <195399.c1275195272@nixpkgs.nixlore.dev>
In-Reply-To: <195399@nixpkgs.nixlore.dev>
References: <195399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195399#issuecomment-1275195272
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The game builds, but I can't run it :
```

[nix-shell:~/.cache/nixpkgs-review/pr-195399-1]$ fheroes2
fheroes2 engine, version: 0.9.20
11.10.2022 21:45:00: [ERROR]	main:  Exception 'No AGG data files found.' occurred during application runtime.
```

I had a similar problem with a [previous PR](https://github.com/NixOS/nixpkgs/pull/190937), but it was later [fixed](https://github.com/NixOS/nixpkgs/pull/186343) by @trofi. @trofi, can you reproduce my problem?
