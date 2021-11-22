From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.installer: increase the VM memory
Date: Mon, 22 Nov 2021 10:10:33 +0000
Message-ID: <146810.c975360699@nixpkgs.nixlore.dev>
In-Reply-To: <146810@nixpkgs.nixlore.dev>
References: <146810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146810#issuecomment-975360699
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this PR caused `nixosTests.installer.luksroot` [hang](https://hydra.nixos.org/build/159047895/nixlog/1/tail) instead, exchanging one blocker for another one.  I don't understand this at all.
