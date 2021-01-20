From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 20 Jan 2021 11:40:12 +0000
Message-ID: <100655.c763545700@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-763545700
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> proprietary binaries aren't a problem per se, if it's just that, we can mostly run patchelf on them

This is not something that can be legally or practically done at scale, and seems very unlikely to be something that Valve are ever going to support. If normal NixOS isn't suitable for running an unmodified proprietary binary, then you'll need to use a container that is - whether that's the bwrap environment described earlier in this issue, or Flatpak, or something else.
