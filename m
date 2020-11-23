From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamomacore: remove as unmaintained
Date: Mon, 23 Nov 2020 22:18:26 +0000
Message-ID: <104446.c732458468@nixpkgs.nixlore.dev>
In-Reply-To: <104446@nixpkgs.nixlore.dev>
References: <104446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104446#issuecomment-732458468
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am ok to add this software, but:

1) as the previous was broken since ages, I suppose nobody use it currently
2) I am not sure what their "release" suffix a19 means, but from other tags I guess alpha, and the fetch phase doesn't work:

```
From https://github.com/ArashPartow/exprtk
 * [new branch]      master     -> origin/master
fatal: reference is not a tree: d312ba91419c9cb12c8279fd3a19096d39dfcb5e
Unable to checkout d312ba91419c9cb12c8279fd3a19096d39dfcb5e from https://github.com/ArashPartow/exprtk.
```
