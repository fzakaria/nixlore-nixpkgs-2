From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 27 Oct 2022 00:34:17 +0000
Message-ID: <189539.c1292811518@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1292811518
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all.

This push addresses a majority of comments surrounding the docs and flags, as well as fixes using old lockfiles with modern npm. As such, I've marked this PR as ready for review.

I still need to find a clean way to make a `npmSourceRoot` -- just not sure what to name it. This option would allow specifying a path to `cd` to, where the `package-lock.json` is.  Thoughts welcome.

For future reference: [that one Nix test is failing even when marked as flaky](https://github.com/NixOS/nixpkgs/actions/runs/3333573451/jobs/5515637797). Triggered a re-run.
