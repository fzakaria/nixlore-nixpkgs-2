From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.dominate: 2.5.1 -> 2.5.2
Date: Fri, 28 Aug 2020 01:16:14 +0000
Message-ID: <96502.r477181109@nixpkgs.nixlore.dev>
In-Reply-To: <96502@nixpkgs.nixlore.dev>
References: <96502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96502#pullrequestreview-477181109
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure why it breaks flask-admin... but it does

```
 No such file or directory
cannot build derivation '/nix/store/a24h035adkwcx2i7f5pgyrfbil2qhs7h-python3.8-flask-admin-1.5.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0kns76am3ww9inlqsrd9sdy2n9wmrynm-buku-4.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k0az2azvid8v5v0f6y1pn6frqjs1zkmw-env.drv': 1 dependencies couldn't be built
[7 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/k0az2azvid8v5v0f6y1pn6frqjs1zkmw-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/96502
1 package failed to build:
buku

6 packages built:
python27Packages.dominate python27Packages.flask-bootstrap python37Packages.dominate python37Packages.flask-bootstrap python38Packages.dominate python38Packages.flask-bootstrap
```
