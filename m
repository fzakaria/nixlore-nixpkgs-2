From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow-haskell: Unbreak / update to Tensorflow 2.4
Date: Wed, 28 Apr 2021 14:02:32 +0000
Message-ID: <119411.c828481725@nixpkgs.nixlore.dev>
In-Reply-To: <119411@nixpkgs.nixlore.dev>
References: <119411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119411#issuecomment-828481725
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just logging some debugging work:

- the problem is in decoding bytestrings, the general queue functionality seems to work
- building from source in Stack, using `nightly-2021-04-06` (same version as the Nix branch is using), does not exhibit this problem
