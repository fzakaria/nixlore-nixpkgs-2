From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capnproto: move openssl to propagatedBuildInputs
Date: Tue, 16 Aug 2022 11:47:51 +0000
Message-ID: <186939.c1216527405@nixpkgs.nixlore.dev>
In-Reply-To: <186939@nixpkgs.nixlore.dev>
References: <186939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186939#issuecomment-1216527405
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 186939` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- rr-unstable
- sonic-lineup

  17 packages built:

- brise
- capnproto
- capnproto-java
- cargo-rr
- clickhouse
- fcitx-engines.rime
- fcitx5-rime
- ibus-engines.rime
- laminar
- librime
- python310Packages.pycapnp
- sequoia (python310Packages.sequoia)
- python39Packages.pycapnp
- python39Packages.sequoia
- rime-data
- rr
- sonic-visualiser

rr-unstable and sonic-lineup are already broken on master without https://github.com/NixOS/nixpkgs/pull/186558
