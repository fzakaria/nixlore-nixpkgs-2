From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: 0.14.0 -> 0.15.0
Date: Thu, 11 Feb 2021 00:33:10 +0000
Message-ID: <112657.c777134227@nixpkgs.nixlore.dev>
In-Reply-To: <112657@nixpkgs.nixlore.dev>
References: <112657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112657#issuecomment-777134227
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't tell me these are new build failures if they clearly aren't. I took the liberty to check hydra and just a few examples (on python38) those have been failing quite consistently on master.

- https://hydra.nixos.org/job/nixpkgs/trunk/python38Packages.qiskit.x86_64-darwin
- https://hydra.nixos.org/job/nixpkgs/trunk/python38Packages.entrance.x86_64-darwin
- https://hydra.nixos.org/job/nixpkgs/trunk/python38Packages.entrance-with-router-features.x86_64-darwin
- https://hydra.nixos.org/job/nixpkgs/trunk/python38Packages.sanic.x86_64-darwin
- https://hydra.nixos.org/job/nixpkgs/trunk/python38Packages.sanic-auth.x86_64-darwin

Though I have to say I'm not sure what's up with aioxtensions.
