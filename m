From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `authenticator-4.1.6`: Failed to retrieve template child
Date: Sat, 18 Feb 2023 12:56:27 +0000
Message-ID: <216770.c1435664063@nixpkgs.nixlore.dev>
In-Reply-To: <216770@nixpkgs.nixlore.dev>
References: <216770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216770#issuecomment-1435664063
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you’re updating the version to point to an unreleased version the `version` should `= "unstable-YYYY-MM-DD"`

Indeed, thanks.

What I meant was that I'm not entirely sure that setting `rev` in `fetchFromGitLab` to `d5479bf9` (via `version`) does indeed let me build from a branch. I could not find a definitive reference for that, but it seems to work.

I've added the rust backtrace to https://gitlab.gnome.org/GNOME/fractal/-/merge_requests/1227 - _Draft: general: Use AdwDualPaneView and AdwAdaptiveState_
