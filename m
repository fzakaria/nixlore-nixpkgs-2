From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Tue, 01 Feb 2022 10:16:23 +0000
Message-ID: <143820.c1026679369@nixpkgs.nixlore.dev>
In-Reply-To: <143820@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#issuecomment-1026679369
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a 10% speedup for hydra does seem tempting

A 10% speedup for making things impure and fairly uncontrollable? Not worth it if you ask me.

Bazel has had support for jobservers for a while, but integrating takes human-*years* to get right and bug-free. The complexity is devillish.
