From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Mon, 06 Dec 2021 09:13:48 +0000
Message-ID: <147557.c986581734@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-986581734
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added discord and the wrapper scripts for the 2 *-wayland packages

I think this is good to merge and backport to 21.11.

---

For the wrapping, it would be nice if there was a less error-prone way of providing the makeWrapper arguments. Perhaps a `--plugin ${pkgs.electronWrapSupport}` flag to makeWrapper that evaluates the given script at build time and lets it add extra configuration to the wrapper declaration. What do you think @abbradar? Note that that does not block this PR, just a thought.
