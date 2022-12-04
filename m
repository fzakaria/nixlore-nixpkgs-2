From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Switch default openFirewall to false for NixOS services
Date: Sun, 04 Dec 2022 18:18:48 +0000
Message-ID: <204472.c1336483468@nixpkgs.nixlore.dev>
In-Reply-To: <204472@nixpkgs.nixlore.dev>
References: <204472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204472#issuecomment-1336483468
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, please. In case you don't know how to do it, I usually do this:

* Add a note in `nixos/doc/manual/release-notes/rl-2305.section.md` (below "Backward Incompatibilities")
* run `./nixos/doc/manual/md-to-db.sh`
* Test / Review your changes by running `nix-build nixos/release.nix -A manualHTML.x86_64-linux` and opening via e.g. `firefox ./result/share/doc/nixos/index.html`.
