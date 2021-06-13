From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 13 Jun 2021 07:29:34 +0000
Message-ID: <124095.c860167086@nixpkgs.nixlore.dev>
In-Reply-To: <124095@nixpkgs.nixlore.dev>
References: <124095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124095#issuecomment-860167086
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/darwin-maintainers x86_64-darwin stdenv breakage in gnum4. https://hydra.nixos.org/build/145132415

```
In file included from /nix/store/zxyiijj7wrrzzc6fy18k3rj0pz353s1s-bootstrap-stage0-Libsystem/include/stddef.h:69:
/nix/store/zxyiijj7wrrzzc6fy18k3rj0pz353s1s-bootstrap-stage0-Libsystem/include/sys/_types/_ptrdiff_t.h:31:28: error: 'long type-name' is invalid
typedef __darwin_ptrdiff_t ptrdiff_t;
                           ^
./config.h:1749:19: note: expanded from macro 'ptrdiff_t'
#define ptrdiff_t long
                  ^
1 error generated.
make[3]: *** [Makefile:1915: gl_avltree_oset.o] Error 1
```
