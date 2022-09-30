From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.33.0 -> 0.34.0
Date: Fri, 30 Sep 2022 10:30:32 +0000
Message-ID: <193341.c1263400022@nixpkgs.nixlore.dev>
In-Reply-To: <193341@nixpkgs.nixlore.dev>
References: <193341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193341#issuecomment-1263400022
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this update broke fzf for me.

```
❯ fzf
fatal error: mallocgc called without a P or outside bootstrapping
runtime: panic before malloc heap initialized
```

Reverting this commit makes it work. I'm on nixos-unstable-small (bd9f4f3ae03).
