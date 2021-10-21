From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: 2.33.1 -> 2.34.3
Date: Thu, 21 Oct 2021 00:50:54 +0000
Message-ID: <142430.r785115401@nixpkgs.nixlore.dev>
In-Reply-To: <142430@nixpkgs.nixlore.dev>
References: <142430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142430#pullrequestreview-785115401
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM, could build on NixOS x86-64

```
[nix-shell:~/.cache/nixpkgs-review/pr-142430]$ ledger-live-desktop --version
Ledger Live 2.34.3
init
Checking for update
Generated new staging user ID: 5c52aafc-1bec-5d32-8985-3756e9922fd9
spawned internal process 99
Update for version 2.34.3 is not available (latest version: 2.34.3, downgrade is disallowed).
ending process 99 ...
internal process 99 got killed by signal SIGSEGV
```

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>
