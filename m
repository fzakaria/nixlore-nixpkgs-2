From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox hardware video acceleration failes due to missing kcmp() system call
Date: Mon, 15 Feb 2021 21:16:20 +0000
Message-ID: <112082.c779451111@nixpkgs.nixlore.dev>
In-Reply-To: <112082@nixpkgs.nixlore.dev>
References: <112082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112082#issuecomment-779451111
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `CHECKPOINT_RESTORE` was removed from `EXPERT` with this commit, which landed in Linux 4.19:
```
commit 5cb366bb3a746f6b06ea086b322e21e345401c9d
Author: Adrian Reber <adrian@lisas.de>
Date:   Tue Aug 21 22:01:17 2018 -0700

    init/Kconfig: remove EXPERT from CHECKPOINT_RESTORE
 ```
