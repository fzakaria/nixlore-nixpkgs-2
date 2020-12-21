From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 28.16.0 -> 28.17.0
Date: Mon, 21 Dec 2020 18:14:53 +0000
Message-ID: <107329.c749120042@nixpkgs.nixlore.dev>
In-Reply-To: <107329@nixpkgs.nixlore.dev>
References: <107329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107329#issuecomment-749120042
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build for me:

```
pbb@onyx:~]$ nix build -f https://github.com/OPNA2608/nixpkgs/archive/update/palemoon-28.17.0/21.03.tar.gz palemoon
builder for '/nix/store/rvw0zwiqndjccd5yxy9hylhv0aa7sv3k-palemoon-28.17.0.drv' failed with exit code 2; last 10 log lines:
  78 0:25.67(B cd testlib; /nix/store/6mic0pcmp4va0ghx7hn5wl3jl4ll4h2q-gnumake-4.3/bin/make private_export
  78 0:25.68(B There are no private exports.
  78 0:25.68(B There are no private exports.
  78 0:25.68(B There are no private exports.
  78 0:36.70(B make[3]: *** [/build/source/platform/config/recurse.mk:33: export] Error 2
  78 0:36.70(B make[2]: *** [/build/source/platform/config/rules.mk:494: default] Error 2
  78 0:36.70(B make[1]: *** [/build/source/client.mk:406: realbuild] Error 2
  78 0:36.70(B make: *** [client.mk:164: build] Error 2
  78 0:36.72(B 0 compiler warnings present.
[0 built (1 failed)]
error: build of '/nix/store/rvw0zwiqndjccd5yxy9hylhv0aa7sv3k-palemoon-28.17.0.drv' failed
```

Full log at https://termbin.com/3l4u
