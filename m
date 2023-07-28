From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: fix parallel build failure on unwind_prot.o
Date: Fri, 28 Jul 2023 19:08:48 +0000
Message-ID: <245252.c1656198141@nixpkgs.nixlore.dev>
In-Reply-To: <245252@nixpkgs.nixlore.dev>
References: <245252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245252#issuecomment-1656198141
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin builders say:

```
error: building of '/nix/store/lp8mbjmgx5ybg6rsmzd1rc79f0swgbb2-llvm-11.1.0.drv!out' from .drv file timed out after 3600 seconds
```
