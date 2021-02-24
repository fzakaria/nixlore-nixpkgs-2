From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-ethereum: Make multi output
Date: Wed, 24 Feb 2021 15:22:39 +0000
Message-ID: <113960.c785152204@nixpkgs.nixlore.dev>
In-Reply-To: <113960@nixpkgs.nixlore.dev>
References: <113960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113960#issuecomment-785152204
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be perfectly clear: The outputs list is _not_ an exhaustive list over all binaries, but a list of separate _outputs_ ( https://nixos.org/manual/nixpkgs/stable/#chap-multiple-output ) to make runtime closure sizes smaller.

We do build all `go-ethereum` binaries, just as we did before, they are in the standard `out` output.
