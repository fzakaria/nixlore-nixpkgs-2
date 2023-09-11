From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytorch-pfn-extras: fix build error
Date: Mon, 11 Sep 2023 17:00:38 +0000
Message-ID: <253845.c1714262251@nixpkgs.nixlore.dev>
In-Reply-To: <253845@nixpkgs.nixlore.dev>
References: <253845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253845#issuecomment-1714262251
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
E       RuntimeError: DataLoader worker (pid 880) is killed by signal: Aborted.
```
looks like it got oom killed or something like that?
