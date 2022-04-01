From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bird: drop bird1 package & modules; hardening
Date: Fri, 01 Apr 2022 18:57:00 +0000
Message-ID: <161193.c1086228985@nixpkgs.nixlore.dev>
In-Reply-To: <161193@nixpkgs.nixlore.dev>
References: <161193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161193#issuecomment-1086228985
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` says a5276e1fbdb1773554fb882ad4432116b9b4d918 broke `nix-build -A bird nixos/tests/prometheus-exporters.nix`

[Failed build logs](https://hydra.nixos.org/build/171140708) show the error `dial unix /var/run/bird.ctl: connect: no such file or directory`
