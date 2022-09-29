From: "artemislena" <artemislena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor on aarch64 is built without libseccomp (just for tracking; waiting for upstream sandbox fix)
Date: Thu, 29 Sep 2022 14:27:35 +0000
Message-ID: <193526.c1262364720@nixpkgs.nixlore.dev>
In-Reply-To: <193526@nixpkgs.nixlore.dev>
References: <193526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193526#issuecomment-1262364720
X-GitHub-Login: artemislena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

L: Oh, alright. Didn't actually check the Nix file, sorry.  Seems like latest release (0.4.7) doesn't have the fix yet ‒ commits from https://gitlab.torproject.org/tpo/core/tor/-/merge_requests/574/commits haven't arrived in https://gitlab.torproject.org/tpo/core/tor/-/commits/release-0.4.7/src/lib/sandbox/sandbox.c yet.
