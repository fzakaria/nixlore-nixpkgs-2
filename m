From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: 2.34.3 -> 2.34.4
Date: Wed, 03 Nov 2021 00:47:01 +0000
Message-ID: <144308.c958558420@nixpkgs.nixlore.dev>
In-Reply-To: <144308@nixpkgs.nixlore.dev>
References: <144308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144308#issuecomment-958558420
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this package actually work for you? I've tried it a couple times out of curiosity and it fails every time:

```
❯ ./result/bin/ledger-live-desktop 
Ledger Live 2.34.4
init
Checking for update
Generated new staging user ID: e82b9733-e858-5fa0-aa2c-bf9f564aa81c
spawned internal process 143
Update for version 2.34.4 is not available (latest version: 2.34.4, downgrade is disallowed).
internal process 143 got killed by signal SIGSEGV
```
