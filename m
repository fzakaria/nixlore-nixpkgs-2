From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39: 3.9.12 -> 3.9.13
Date: Sun, 05 Jun 2022 14:35:12 +0000
Message-ID: <174005.c1146815861@nixpkgs.nixlore.dev>
In-Reply-To: <174005@nixpkgs.nixlore.dev>
References: <174005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174005#issuecomment-1146815861
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This apparently broke the build of `black` (tests) on aarch64-linux, and consequently [very many NixOS tests](https://hydra.nixos.org/eval/1764069?filter=aarch64-linux#tabs-new).  (This is the only related thing in PR #175627.)

https://hydra.nixos.org/build/179001754
