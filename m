From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pijul:_1.0.0-alpha.53_=E2=86=92_1.0.0-alpha.54?=
Date: Sun, 17 Oct 2021 14:58:24 +0000
Message-ID: <141901.c945140221@nixpkgs.nixlore.dev>
In-Reply-To: <141901@nixpkgs.nixlore.dev>
References: <141901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141901#issuecomment-945140221
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
git log origin/master --grep='→' --pretty=oneline | wc -l   1988ms  Sun 17 Oct 2021 09:57:07 AM CDT
2520
```

vs

```
git log origin/master --grep='->' --pretty=oneline | wc -l  1999ms  Sun 17 Oct 2021 09:57:10 AM CDT
122402
```
