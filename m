From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.05] onionshare: 2.3.1 -> 2.4
Date: Wed, 06 Oct 2021 17:29:02 +0000
Message-ID: <140661.c936746522@nixpkgs.nixlore.dev>
In-Reply-To: <140661@nixpkgs.nixlore.dev>
References: <140661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140661#issuecomment-936746522
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a side note, I'm a bit surprised that it passed all the tests. I guess it isn't able to determine whether it's a usable tor until the daemon is started... and the tests are run against a mocked-out tor service?

I suppose adding a nixos test would have caught this.
