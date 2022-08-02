From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quick-lint-js: 2.6.0 -> 2.8.0
Date: Tue, 02 Aug 2022 13:22:31 +0000
Message-ID: <184535.c1202548538@nixpkgs.nixlore.dev>
In-Reply-To: <184535@nixpkgs.nixlore.dev>
References: <184535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184535#issuecomment-1202548538
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkg-review NixOS Linux x64 build went fine
```
1 package built:
quick-lint-js
```
when trying to run the program I get
```
./results/quick-lint-js/bin/quick-lint-js: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```
not sure how to test it, maybe @ratsclub you can check it?
