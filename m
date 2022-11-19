From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNpmDeps: allow package-json.lock symlinks
Date: Sat, 19 Nov 2022 14:43:27 +0000
Message-ID: <201731.c1320899918@nixpkgs.nixlore.dev>
In-Reply-To: <201731@nixpkgs.nixlore.dev>
References: <201731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201731#issuecomment-1320899918
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah thinking about it more, this does seem like a much more obvious solution (it was what I intuitively tried at first until the diagnostic message told me otherwise as well)

@SuperSandro2000, for this PR can you also change the below diagnostic message to suggest linking the package-lock.json in `postPatch` or in `patches`? (instead of just the latter)

https://github.com/NixOS/nixpkgs/blob/d6bfbba0e69510cc4c29b00b4138af528eeed34a/pkgs/build-support/node/fetch-npm-deps/default.nix#L122
