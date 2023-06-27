From: "jensbin" <jensbin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evdi: unstable-20221013 -> 1.13.1
Date: Tue, 27 Jun 2023 17:54:57 +0000
Message-ID: <239883.c1609973440@nixpkgs.nixlore.dev>
In-Reply-To: <239883@nixpkgs.nixlore.dev>
References: <239883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239883#issuecomment-1609973440
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very high-level: Attaching to a displaylink docking station w/o `evdi` (this package) and `displaylink` (the other package) does not show any output. Because of missing proprietary displaylink software.

Instruction how to enable display on nixos are on that wiki: https://nixos.wiki/wiki/Displaylink

With these instructions the monitor signal is getting through the displaylink of the dock.

There are a couple of changes listed in evdi and displaylink changelog, the most obvious is that the version <1.13.1 does not compile with kernels >6.1
