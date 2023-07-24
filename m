From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.9.7 -> 1.9.8 and redo package
Date: Mon, 24 Jul 2023 20:40:00 +0000
Message-ID: <245170.c1648573929@nixpkgs.nixlore.dev>
In-Reply-To: <245170@nixpkgs.nixlore.dev>
References: <245170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245170#issuecomment-1648573929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why the cache is suddenly no longer reproducible

```
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cachedYN00138;;: │ zip-stream@npm:4.1.0 can't be found in the cache and will be fetched from the remote registry
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cachedYN00138;;: │ yargs@npm:16.2.0 can't be found in the cache and will be fetched from the remote registry
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cachedYN00138;;: │ yeast@npm:0.1.2 can't be found in the cache and will be fetched from the remote registry
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cachedYN00138;;: │ yocto-queue@npm:0.1.0 can't be found in the cache and will be fetched from the remote registry
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cachedYN00138;;: │ zip-stream@npm:4.1.0 can't be found in the cache and will be fetched from the remote registry
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cachedYN00138;;: │ zwitch@npm:2.0.4 can't be found in the cache and will be fetched from the remote registry
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cachedYN00138;;: │ yeast@npm:0.1.2 can't be found in the cache and will be fetched from the remote registry
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cachedYN00138;;: │ yocto-queue@npm:0.1.0 can't be found in the cache and will be fetched from the remote registry
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cachedYN00138;;: │ zip-stream@npm:4.1.0 can't be found in the cache and will be fetched from the remote registry
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cachedYN00138;;: │ zwitch@npm:2.0.4 can't be found in the cache and will be fetched from the remote registry
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0013---fetch_not_cachedYN00138;;: │ meta-marked@https://github.com/hedgedoc/meta-marked.git#commit=0cb5065253ab0f9851baec34dc9edbb40eabf3d0 can't be found in the cache and will be fetched from the remote repository
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0018---cache_checksum_mismatchYN00188;;: │ meta-marked@https://github.com/hedgedoc/meta-marked.git#commit=0cb5065253ab0f9851baec34dc9edbb40eabf3d0: The remote archive doesn't match the expected checksum
➤ YN0000: └ Completed in 11s 602ms
➤ YN0000: Failed with errors in 11s 821ms
error: builder for '/nix/store/l9awjs5iprv9h4yya9dwvhqjsmcx1i5z-hedgedoc-1.9.8-offline-cache.drv' failed with exit code 1;
```
