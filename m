From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellcheck: add override for newer version
Date: Tue, 30 Nov 2021 01:11:00 +0000
Message-ID: <147780.c982186661@nixpkgs.nixlore.dev>
In-Reply-To: <147780@nixpkgs.nixlore.dev>
References: <147780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147780#issuecomment-982186661
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cleanup` label was added because `doDistribute` doesn't include all of the platforms that were set previously e.g. `aarch64-linux`.

https://github.com/NixOS/nixpkgs/blob/14d0efe51a8fad83a0021fd27162f0451471a6f8/pkgs/development/haskell-modules/lib/compose.nix#L124

Not sure what to do about that?
