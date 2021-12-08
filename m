From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2 -> 2.6.2.1
Date: Wed, 08 Dec 2021 16:29:02 +0000
Message-ID: <149653.c988970267@nixpkgs.nixlore.dev>
In-Reply-To: <149653@nixpkgs.nixlore.dev>
References: <149653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149653#issuecomment-988970267
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record, Agda fails with segfault during linking on m1 Mac. I suppose it always failed this way, and this PR wasn't intended to change that.
> 
> ```
>        > Linking dist/build/agda/agda ...
>        > /nix/store/bp55vzlmcyqcx9n08pkzslvks10zybwc-clang-wrapper-11.1.0/bin/ld: line 256: 58415 Segmentation fault: 11  /nix/store/3fl5z9yfnz08kjb4cnhw2w8a2zsm5qim-cctools-binutils-darwin-949.0.1/bin/ld ${extraBefore+"${extraBefore[@]}"} ${params+"${params[@]}"} ${extraAfter+"${extraAfter[@]}"}
> ```

That sounds bad :( do we know this already? I can't find an issue related to this.
