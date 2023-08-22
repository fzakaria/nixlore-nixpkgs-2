From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.20.2-0 -> 1.20.3-0
Date: Tue, 22 Aug 2023 20:21:57 +0000
Message-ID: <250797.r1590276726@nixpkgs.nixlore.dev>
In-Reply-To: <250797@nixpkgs.nixlore.dev>
References: <250797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250797#pullrequestreview-1590276726
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 250797` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- forgejo
- forgejo.data

-----

Result of `nixpkgs-review pr 250797` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- forgejo
- forgejo.data

---

Darwin is apparently marked as broken, and still fails:
```
# code.gitea.io/gitea
/nix/store/gmdil38k3bybmilk4dfsx23n747mgv2q-go-1.20.7/share/go/pkg/tool/darwin_arm64/link: running clang failed: exit status 1
Undefined symbols for architecture arm64:
  "_pam_start_confdir", referenced from:
      __cgo_2acff6458d83_Cfunc_pam_start_confdir in 000023.o
      _check_pam_start_confdir in 000024.o
     (maybe you meant: _check_pam_start_confdir, __cgo_2acff6458d83_Cfunc_check_pam_start_confdir , __cgo_2acff6458d83_Cfunc_pam_start_confdir )
ld: symbol(s) not found for architecture arm64
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
