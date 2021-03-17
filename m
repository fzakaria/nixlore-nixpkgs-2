From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'Viber' hash mismatch in release-20.09
Date: Wed, 17 Mar 2021 17:46:25 +0000
Message-ID: <116649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116649
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`viber` fails to build in `release-20.09` because of a hash mismatch

```
hash mismatch in fixed-output derivation '/nix/store/gb3nafqslnmmrz3853wxll4k4vdjj68b-viber.deb':
  wanted: sha256:06mp2wvqx4y6rd5gs2mh442qcykjrrvwnkhlpx0lara331i2p0lj
  got:    sha256:0rs26x0lycavybn6k1hbb5kzms0zzcmxlrmi4g8k7vyafj6s8dqh
  ```
Here's a log showing it: https://gist.github.com/r-rmcgibbo/87d89bb6733ad6ce0da72ef50a472c86
I noticed this when @r-rmcgibbo built a PR for 20.09. It appears that the same package builds fine on `master`.

cc @jagajaga

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116649
