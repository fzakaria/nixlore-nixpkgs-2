From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fast nixos test eval
Date: Thu, 11 May 2023 14:30:53 +0000
Message-ID: <230523.c1544093740@nixpkgs.nixlore.dev>
In-Reply-To: <230523@nixpkgs.nixlore.dev>
References: <230523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230523#issuecomment-1544093740
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the change that disabled aliases on hydra, because a few tests were not compatible with that.

Other than that, I've added this to `all-tests.nix`'s `runTest` and tested on hydra that it works.
For now it has a small effect though, because many tests still use the `handleTest`, as [mentioned](https://github.com/NixOS/nixpkgs/pull/230523#discussion_r1186867922).
