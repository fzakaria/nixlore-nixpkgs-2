From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: Add pzstd to compiled binaries
Date: Sat, 10 Jul 2021 18:58:15 +0000
Message-ID: <128824.c877687130@nixpkgs.nixlore.dev>
In-Reply-To: <128824@nixpkgs.nixlore.dev>
References: <128824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128824#issuecomment-877687130
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, they create a gen_html, and then immediately execute it
```
/nix/store/zj81gr7rmfva41iv9hv8dlfr5ks3c246-bash-4.4-p23/bin/bash: ./gen_html: cannot execute binary file: Exec format error
```
