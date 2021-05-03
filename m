From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] undistract-me: init at unstable-2020-08-09
Date: Mon, 03 May 2021 17:06:52 +0000
Message-ID: <120800.c831398743@nixpkgs.nixlore.dev>
In-Reply-To: <120800@nixpkgs.nixlore.dev>
References: <120800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120800#issuecomment-831398743
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My argument is that the undistract-me logic would be better served in e.g. nixos/modules/programs/bash/undistract-me.nix rather than in nixos/modules/programs/bash/bash.nix.

@lukegb Oh yeah, that's a good idea. Especially since it has its own sub-configuration. Would we also want to do the same thing for `bashCompletion` & `lsColors`, even though they only have an enable option?
