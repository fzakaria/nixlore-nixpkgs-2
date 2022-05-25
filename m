From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ffmpeg-full` binaries do not run on x86-64 NixOS
Date: Wed, 25 May 2022 16:48:16 +0000
Message-ID: <174334.c1137542268@nixpkgs.nixlore.dev>
In-Reply-To: <174334@nixpkgs.nixlore.dev>
References: <174334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174334#issuecomment-1137542268
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The system is built from nixos-21.11 (8b3398bc7587ebb79f93dfeea1b8c574d3c6dba1). This, in theory, should not influence packages I pull from nixpkgs-unstable with `nix build` or `nix shell`. The machine that experiences this problem is a laptop that I use X and Plasma on, and everything in that is built against glibc2.33. The main difference between that and the remote machine is that the remote machine is not running X, although it obviously also has a different configuration, with different packages, and is running different services.

I used cache.nixos.org to pull the package, and now I've also rebuilt it from a Nixpkgs checkout at 41cc1d5d95841, with `nix build --rebuild .#ffmpeg-full` with no errors, so that is probably not the problem.
