From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcrossguid: 2016-02-21 -> 2019-05-29
Date: Wed, 31 Mar 2021 21:18:28 +0000
Message-ID: <118157.c811472077@nixpkgs.nixlore.dev>
In-Reply-To: <118157@nixpkgs.nixlore.dev>
References: <118157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118157#issuecomment-811472077
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I came up with: https://github.com/NixOS/nixpkgs/commit/e1d4fb2485b563a753a15994af2343a0668136ac

In the future I think it would be best if:
- `libcrossguid` were to officially release a new version
- `kodi` were to bump the version of `libcrossguid` they use to the above mentioned new release, adjusting their build system accordingly
- `nixpkgs` were to revert back to using our own version of `libcrossguid`, undoing the commit I have proposed

Each step relies on the prior, so this might take a while. Let me know if I got any of this wrong, otherwise feel free to use the commit in this PR.
