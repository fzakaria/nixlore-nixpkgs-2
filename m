From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ffmpeg-full` binaries do not run on x86-64 NixOS
Date: Tue, 24 May 2022 23:55:05 +0000
Message-ID: <174334.c1136542597@nixpkgs.nixlore.dev>
In-Reply-To: <174334@nixpkgs.nixlore.dev>
References: <174334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174334#issuecomment-1136542597
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering that my store path is the same as the one you're getting, and is what's output from `nix build github:nixos/nixpkgs/41cc1d5d9584103be4108c1815c350e07c807036#ffmpeg-full`, I don't think I'm running a different binary.

On the other hand, the same `ffmpeg-full` *does* work on another (headless) NixOS system of mine built from the same nixos-21.11 rev, so it does seem to be something with my environment on this machine, which is kind of surprising, because I did not expect that to happen on NixOS.
