From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencascade: enable macOS build and add features
Date: Sun, 20 Sep 2020 12:03:24 +0000
Message-ID: <97661.c695779376@nixpkgs.nixlore.dev>
In-Reply-To: <97661@nixpkgs.nixlore.dev>
References: <97661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97661#issuecomment-695779376
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM (aside from the fetchpatch failure).

> Opencascade-occt works fine, but opencascade (OCE) was only enabled to build on Linux.

I'm not 100% sure I understand you.  `opencascade-occt` is the new, preferred, upstream version.  Our kicad package uses it by default.  If possible, you should use it on mac as well.
