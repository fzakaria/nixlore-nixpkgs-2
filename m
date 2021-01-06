From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slimserver: add perlPackages.ArchiveZip as a dependency
Date: Wed, 06 Jan 2021 21:06:28 +0000
Message-ID: <108612.c755696198@nixpkgs.nixlore.dev>
In-Reply-To: <108612@nixpkgs.nixlore.dev>
References: <108612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108612#issuecomment-755696198
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this change by rebasing it onto `nixos-20.09` (`git rebase --onto origin/nixos-20.09 HEAD^`) and performing `nixos-rebuild -I "nixpkgs=$(pwd)" switch`, after which I was able to install the Spotify plugin via the web UI on my x64 NAS. 

I still have trouble doing the same on a Raspberry PI 4 due to some issues with a seemingly missing `IOSocketSSL` includes (which are in the Nix expression, though). I'll open an issue for this, as I wasn't able to figure out a fix myself.

Edit: See #108617
