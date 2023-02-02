From: "icyrockcom" <icyrockcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.tophat: patch missing dependency
Date: Thu, 02 Feb 2023 21:34:37 +0000
Message-ID: <201318.c1414404075@nixpkgs.nixlore.dev>
In-Reply-To: <201318@nixpkgs.nixlore.dev>
References: <201318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201318#issuecomment-1414404075
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde I've cherry-picked rhoriguchi's commit:

https://github.com/rhoriguchi/nixpkgs/commit/5da1db47bf1f4610e86bf744855fa40f937d5949

```
commit 5da1db47bf1f4610e86bf744855fa40f937d5949 (rhoriguchi/gnomeExtensions.tophat)
```

on top of the current nixpkgs:nixos-unstable HEAD:

https://github.com/NixOS/nixpkgs/commit/e1e1b192c1a5aab2960bf0a0bd53a2e8124fa18e

```
commit e1e1b192c1a5aab2960bf0a0bd53a2e8124fa18e (origin/nixos-unstable)
```

and tophat is now working for me.
