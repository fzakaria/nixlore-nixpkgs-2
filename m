From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Thu, 18 Jun 2020 22:24:53 +0000
Message-ID: <89493.c646335669@nixpkgs.nixlore.dev>
In-Reply-To: <89493@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#issuecomment-646335669
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

First of all, thank you for the contribution!

Sorry for the nitpick, but there should be 2 commits: one adding you as a maintainer and another adding the package. You can just run this:
```
git reset
git add maintainers
git commit -m "maintainers: add silviogutierrez"
git add pkgs
git commit -m "wait-for-it: init at unstable-2020-02-05"
```
in a clean checkout.
