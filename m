From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libproxy: 0.4.17 -> 0.4.18 & spidermonkey_78 -> duktape
Date: Tue, 26 Jul 2022 07:37:35 +0000
Message-ID: <181917.c1195119289@nixpkgs.nixlore.dev>
In-Reply-To: <181917@nixpkgs.nixlore.dev>
References: <181917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181917#issuecomment-1195119289
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This regressed the build of `libproxy` on `*-darwin`, with the same error that OfBorg reported :-/
https://hydra.nixos.org/build/184735613
https://hydra.nixos.org/build/184617812
