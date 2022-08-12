From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trivial-builders.nix: Add input argument `passthru` to makeSetupHook
Date: Fri, 12 Aug 2022 20:27:14 +0000
Message-ID: <186323.c1213487855@nixpkgs.nixlore.dev>
In-Reply-To: <186323@nixpkgs.nixlore.dev>
References: <186323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186323#issuecomment-1213487855
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that passing `passthru = { };` breaks nixpkgs-review's and OfBorg's evaluation of outputs, so we cannot make it a default value as we did for `meta`.

Now it is only passed when specified by the user.
