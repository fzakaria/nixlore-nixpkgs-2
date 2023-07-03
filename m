From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix overriding with attrset when finalAttrs isn't used
Date: Mon, 03 Jul 2023 21:43:46 +0000
Message-ID: <241328.r1511799881@nixpkgs.nixlore.dev>
In-Reply-To: <241328@nixpkgs.nixlore.dev>
References: <241328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241328#pullrequestreview-1511799881
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yep, it now matches again, according to the comment I wrote. I'm sorry for making this complicated.

> ```
>   # makeDerivationExtensibleConst == makeDerivationExtensible (_: attrs),
>   # but pre-evaluated for a slight improvement in performance.
> ```

Reviewed-by: roberth <roberth@users.noreply.github.com>
