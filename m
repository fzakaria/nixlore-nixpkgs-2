From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_{15,16,17}.lldb: broken, "ModuleNotFoundError: No module named 'lldb'"
Date: Wed, 20 Sep 2023 21:53:42 +0000
Message-ID: <166604.c1728476917@nixpkgs.nixlore.dev>
In-Reply-To: <166604@nixpkgs.nixlore.dev>
References: <166604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166604#issuecomment-1728476917
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I’m getting an even more egregious error with 16. I think this issue is about 14 though, which doesn’t have this issue for me. (I’m using `nixos-unstable`)

```
~$ nixos-version
23.11.20230914.f2ea252 (Tapir)
~$ nix shell nixpkgs#lldb_16
~$ lldb
/nix/store/7ryjyq988rgag5rin91fa4v5807gyq61-lldb-16.0.6/bin/lldb: error while loading shared libraries: libclang-cpp.so.16: cannot open shared object file: No such file or directory
~ [127]$ 
```
