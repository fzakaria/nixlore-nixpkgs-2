From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cross.nix: nixCrossStatic: do not burden *-darwin builders
Date: Wed, 04 Jan 2023 07:55:43 +0000
Message-ID: <208856.c1370586267@nixpkgs.nixlore.dev>
In-Reply-To: <208856@nixpkgs.nixlore.dev>
References: <208856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208856#issuecomment-1370586267
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of them got dropped:

> in job ‘powerpc64le-nixCrossStatic.nixStatic’:
error: undefined variable 'platforms'

https://hydra.nixos.org/eval/1788729#tabs-removed
