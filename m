From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{jax,jaxlib}: update to 0.4.14
Date: Thu, 03 Aug 2023 01:50:45 +0000
Message-ID: <246712.c1663181505@nixpkgs.nixlore.dev>
In-Reply-To: <246712@nixpkgs.nixlore.dev>
References: <246712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246712#issuecomment-1663181505
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few (8 failed, 3559 passed, 578 skipped, 655 warnings) test failures for tensorflow-datasets on aarch64-linux:
```
ImportError: /nix/store/kh3hv0idxi0vw1n0a1mshrg7ak2flj3b-python3.10-array-record-0.4.0/lib/python3.10/site-packages/array_record/python/array_record_module.so: cannot open shared object file: No such file or directory
```
Unrelated to this PR: https://hydra.nixos.org/build/229991799
