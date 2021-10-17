From: "zenithlight" <zenithlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Sun, 17 Oct 2021 05:25:31 +0000
Message-ID: <124435.c945052270@nixpkgs.nixlore.dev>
In-Reply-To: <124435@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#issuecomment-945052270
X-GitHub-Login: zenithlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried building this and got a hash mismatch error around fetching conduit source from gitlab, any idea?

```
building '/nix/store/w0bnkp1hr144kz5x97qahdb1sy8frdgj-source.drv'...

trying https://gitlab.com/api/v4/projects/famedly%2Fconduit/repository/archive.tar.gz?sha=v0.2.0
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  206k    0  206k    0     0   417k      0 --:--:-- --:--:-- --:--:--  416k
unpacking source archive /build/archive.tar.gz?sha=v0.2.0
hash mismatch in fixed-output derivation '/nix/store/rxdy58cn6244dmy02rhg9lgmd5j672il-source':
  wanted: sha256:09c824392p2q6ir2ar0wfrbp8y2pfn0kwxhwi3ab5s03bs8bps7j
  got:    sha256:0k3313bnv399v738j1xja9hngsmi39r3vzvgwssl5c24yvkvskdr
cannot build derivation '/nix/store/nsqfm5lkycp5nlgl50hy26kbphpq84rm-matrix-conduit-0.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/nsqfm5lkycp5nlgl50hy26kbphpq84rm-matrix-conduit-0.2.0.drv' failed
```
