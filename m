From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.eventlet: 0.30.0 -> 0.30.1
Date: Wed, 03 Feb 2021 17:40:23 +0000
Message-ID: <111717.c772691957@nixpkgs.nixlore.dev>
In-Reply-To: <111717@nixpkgs.nixlore.dev>
References: <111717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111717#issuecomment-772691957
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure of `patroni` should be fixed with #111720.

```bash
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
[1/28/30 built, 7 copied (2.5/2.6 MiB), 0.5 MiB DL] building patroni-1.6.5 (pytestCheckPhase): =================== 1 failed, 376 passed, 1 warning in 7.32s ===================
```
