From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop Wayland window doesn't show anymore
Date: Sun, 12 Sep 2021 14:37:37 +0000
Message-ID: <137377.c917648873@nixpkgs.nixlore.dev>
In-Reply-To: <137377@nixpkgs.nixlore.dev>
References: <137377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137377#issuecomment-917648873
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both this and #137530 appear to be because of https://github.com/vector-im/element-desktop/pull/256#issuecomment-913676319.

Since I expect a new element-desktop release tomorrow (because of https://matrix.org/blog/2021/09/10/pre-disclosure-upcoming-critical-fix-for-several-popular-matrix-clients/), I'd say that we wait and the affected users run `element-desktop` temporarily in X11 mode or apply https://github.com/vector-im/element-desktop/pull/261 to `pkgs.element-desktop` via `overrideAttrs`.
