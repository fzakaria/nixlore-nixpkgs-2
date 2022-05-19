From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pkgconfig: fix pkg-config not always being in PATH
Date: Thu, 19 May 2022 09:46:43 +0000
Message-ID: <171270.c1131480677@nixpkgs.nixlore.dev>
In-Reply-To: <171270@nixpkgs.nixlore.dev>
References: <171270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171270#issuecomment-1131480677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding `propagatedNativeBuildInputs = [ pkg-config ];` back to `pkgs/development/python-modules/pkgconfig/default.nix` is enough to fix the Sage problem. Apologies if anyone saw a now-deleted comment that said the opposite. Below are some output logs which may or may not be useful.

The situation here is a bit complicated. If thtat does not break other users of pkgconfig I would be fine with adding that back.
