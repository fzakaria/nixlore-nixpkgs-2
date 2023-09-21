From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: add nixosTests zsh-history & oh-my-zsh to passthru.tests
Date: Thu, 21 Sep 2023 06:49:44 +0000
Message-ID: <171060.r1637039351@nixpkgs.nixlore.dev>
In-Reply-To: <171060@nixpkgs.nixlore.dev>
References: <171060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171060#pullrequestreview-1637039351
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

LGTM, good idea.

These tests are now passing (on aarch64-linux too):
* https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.allDrivers.zsh-history.x86_64-linux
* https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.oh-my-zsh.x86_64-linux
