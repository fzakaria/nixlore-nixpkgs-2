From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] find-tarballs.nix: Include patches
Date: Tue, 30 Aug 2022 12:58:27 +0000
Message-ID: <188626.c1231632496@nixpkgs.nixlore.dev>
In-Reply-To: <188626@nixpkgs.nixlore.dev>
References: <188626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188626#issuecomment-1231632496
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a `git grep` both script doesn't seem to be documented or be tested.

I overlooked `find-tarballs.nix` is used in `pkgs/top-level/make-tarball.nix` to generate a json with all tarballs to download for a release, it seems to be used to feed Hydra. Maybe hydra is using `copy-tarballs.nix` with this file, so the changes would have no impact.
