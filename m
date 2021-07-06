From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: switch the default sandbox shell from busybox to dash
Date: Tue, 06 Jul 2021 14:34:27 +0000
Message-ID: <129428.c874815499@nixpkgs.nixlore.dev>
In-Reply-To: <129428@nixpkgs.nixlore.dev>
References: <129428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129428#issuecomment-874815499
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we do this, we should also change the sandbox shell in upstream Nix, otherwise we'll get inconsistent behaviour between Nixpkgs users and people who install Nix from the binary tarball.
