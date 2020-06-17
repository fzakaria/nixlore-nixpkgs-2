From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: replace use of tr with string split
Date: Wed, 17 Jun 2020 16:02:48 +0000
Message-ID: <90670.r432551136@nixpkgs.nixlore.dev>
In-Reply-To: <90670@nixpkgs.nixlore.dev>
References: <90670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90670#pullrequestreview-432551136
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM, builds and runs fine.

However, I'd like to ask that you split your changes into two commits, `fish: replace tr with builtin string split` and `fish: prepend paths in fishPreInitHooks`, since they are two unrelated changes (I'm bad at doing this myself).

```
[3 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/90670
1 package built:
fish
```

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
