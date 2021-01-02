From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next (with gcc 10, binutils 2.34 and autoconf 2.70)
Date: Sat, 02 Jan 2021 19:04:32 +0000
Message-ID: <107783.c753516431@nixpkgs.nixlore.dev>
In-Reply-To: <107783@nixpkgs.nixlore.dev>
References: <107783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107783#issuecomment-753516431
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting this now when tyring to do a nixpkgs-review:
```
$ nix-env -f /home/jon/.cache/nixpkgs-review/pr-107783-6/nixpkgs -qaP --xml --out-path --show-trace
error: stack overflow (possible infinite recursion)
$ git worktree prune
```

seeing as `nixpkgs-review` is pretty crucial in most master targeting PRs, I don't think this should land in master until it's able to at least evaluate.
