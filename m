From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whalebird: 4.5.4 -> 4.6.0, add aarch64 support
Date: Sat, 18 Jun 2022 23:29:17 +0000
Message-ID: <176476.c1159581829@nixpkgs.nixlore.dev>
In-Reply-To: <176476@nixpkgs.nixlore.dev>
References: <176476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176476#issuecomment-1159581829
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've applied the feedback:
- added `copyDesktopItems`
- throws on unsupported systems (i think this should already be guarded by `platforms = [ "x86_64-linux" "aarch64-linux" ];` but i made it explicit)
- added myself as maintainer

i rebased against `master` to avoid conflicts with the maintainers list, but the commits before the one which modifies that file are unchanged except for having a different hash.
