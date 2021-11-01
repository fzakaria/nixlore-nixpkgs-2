From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: 0.9.4 -> 0.9.5
Date: Mon, 01 Nov 2021 10:34:16 +0000
Message-ID: <143591.c956119140@nixpkgs.nixlore.dev>
In-Reply-To: <143591@nixpkgs.nixlore.dev>
References: <143591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143591#issuecomment-956119140
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Review per https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] commit message fits guidelines https://github.com/NixOS/nixpkgs/blob/3d76af212df23d005f6cf47d857e1b5648baf917/CONTRIBUTING.md#submitting-changes
- [x] license is still correct (see comments below)
- [x] package build on `x86_64-linux` (built exactly as committed, without rebasing)
- [x] executables tested on `x86_64-linux` (see comment below about tested features)
- [ ] all depending packages build: *there are none*

##### Comments

* The readme file in the source repository doesn't clearly state the GPL version.  However, at the top of the source file `src/qjackctl.cpp` is written "version 2 of the License, or (at your option) any later version", so `meta.license` is still correct.
* Tested these features: start, stop, pick input/output device, play audio with `mpv` (built with jack support), "record" audio with `jack_oscrolloscope`, test connections with the connection "Graph" dialog.
* I'm no longer a regular jack (and qjackctl) user, however, I used it more often 8 years ago, so I though I should give it a try and post a pull request review.  A far as I tested, it works flawlessly!  I recommend this pull request for merging.
