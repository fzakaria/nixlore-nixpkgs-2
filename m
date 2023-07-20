From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: fix stripping
Date: Thu, 20 Jul 2023 22:51:13 +0000
Message-ID: <244449.c1644740143@nixpkgs.nixlore.dev>
In-Reply-To: <244449@nixpkgs.nixlore.dev>
References: <244449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244449#issuecomment-1644740143
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build -f. nixosTests.systemd-boot` fails but it was failing on master

`nix build -f. nixosTests.simple` builds
