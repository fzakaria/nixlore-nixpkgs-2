From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita doesn't build.
Date: Wed, 04 Jan 2023 22:43:41 +0000
Message-ID: <209000.c1371512501@nixpkgs.nixlore.dev>
In-Reply-To: <209000@nixpkgs.nixlore.dev>
References: <209000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209000#issuecomment-1371512501
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually does build, but the most recent build failed on Hydra due to a transient error (builder disk space) and was never restarted: https://hydra.nixos.org/build/203494336

I've built it locally and pushed the storepath `/nix/store/vwp5549a039dsv0ii869284cb3hl40ci-krita-5.1.3` to https://foosteros.cachix.org/ to show that it does in fact build (and also to unblock my own config)

Maybe @vcunat could restart the Hydra job? (or we could get #207330 merged, which would cause a rebuild anyway)
