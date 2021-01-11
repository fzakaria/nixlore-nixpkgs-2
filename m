From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow_2: 2.3.2 -> 2.4.0
Date: Mon, 11 Jan 2021 17:45:43 +0000
Message-ID: <108923.c758113559@nixpkgs.nixlore.dev>
In-Reply-To: <108923@nixpkgs.nixlore.dev>
References: <108923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108923#issuecomment-758113559
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so RE: the failure in the build log above - I've confirmed that when running `nixpkgs-review` on this PR it does pull in `tensorflow-bin` indeed and that's where this error comes from.

Also `tensorflow-bin` is indeed broken before this PR: running `nix-build -A python37Packages.tensorflow-bin` on Nixpkgs master produces exactly the same error.
