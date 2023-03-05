From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Sun, 05 Mar 2023 03:25:35 +0000
Message-ID: <206495.c1454977598@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1454977598
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've rebased your branch to latest nixos-unstable and added some [gcc-unwrapped as a dependency](https://github.com/NixOS/nixpkgs/commit/b91bd7dfe19b4c02e42d70299ebc885b60f1a9fb) which is [similarish to here](https://github.com/NixOS/nixpkgs/pull/218665/files), not sure if that was the cause but it builds now.
> 
> Also since they've just released the 1.5 Beta version, I gave building this a shot and it seems to be working. [86286f4](https://github.com/NixOS/nixpkgs/commit/86286f41b01d6901e335fece713c6dd392f62c71)

Thanks! I've added the fix to the PR and bumped the version.

> Only issue right now is the error "Media playback error: Could not open audio device for playback." when I'm trying to start the webcam.

Hmm, everything seems to be working fine for me with Pipewire.
