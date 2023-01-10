From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] MariaDB: 10.9.4, 10.8.6, 10.6.11, 10.5.18 and 10.4.27
Date: Tue, 10 Jan 2023 05:35:14 +0000
Message-ID: <200197.c1376758565@nixpkgs.nixlore.dev>
In-Reply-To: <200197@nixpkgs.nixlore.dev>
References: <200197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200197#issuecomment-1376758565
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use `llvmPackages.stdenv` on darwin since I saw reports that lld works, but it seems like it doesn't, as it still results in the same error:

```
ld: unknown option: --as-needed
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```

Interestingly, with lld the config check works correctly:
```
-- Performing Test have_CXX__Wl___as_needed
-- Performing Test have_CXX__Wl___as_needed - Failed
```
so I'm not sure why the flag is being passed.

I don't have any other ideas at the moment so don't let me block you.
