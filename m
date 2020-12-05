From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: 1.16.1 -> 1.16.2
Date: Sat, 05 Dec 2020 16:34:29 +0000
Message-ID: <105973.c739318102@nixpkgs.nixlore.dev>
In-Reply-To: <105973@nixpkgs.nixlore.dev>
References: <105973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105973#issuecomment-739318102
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw: I actually tweaked the `update.sh` script locally to run a `git checkout node.nix` after `node2nix` is invoked, as it was generating an invalid `node.nix`. The newly generated one was passing `utillinux` instead of `util-linux` to a downstream derivation.
