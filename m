From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-06-02
Date: Sun, 04 Jun 2023 14:33:32 +0000
Message-ID: <235556.c1575591828@nixpkgs.nixlore.dev>
In-Reply-To: <235556@nixpkgs.nixlore.dev>
References: <235556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235556#issuecomment-1575591828
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.apsw` fails tests, probably after sqlite update (all python versions, all platforms)
  example log: https://hydra.nixos.org/build/222675808/nixlog/3/tail
  /cc maintainer @gador
  Report says that a couple hundred builds depend on this.
