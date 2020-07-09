From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash: 0.5.11 -> 0.5.11.1
Date: Thu, 09 Jul 2020 05:25:07 +0000
Message-ID: <92754.r445297504@nixpkgs.nixlore.dev>
In-Reply-To: <92754@nixpkgs.nixlore.dev>
References: <92754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92754#pullrequestreview-445297504
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 92754` [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:
- dash

- lutris

- lutris-free

- mupen64plus

- tests.writers

- wmii_hg

- wxmupen64plus

This version bump only fixes a bug:

https://git.kernel.org/pub/scm/utils/dash/dash.git/commit/?h=v0.5.11.1&id=7249493949314557a5d22f52315713e5f9013e15

So, this should be low-impact and something that we want.

Seems like Darwin was failing before, I'll look later whether there is an easy fix.

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
