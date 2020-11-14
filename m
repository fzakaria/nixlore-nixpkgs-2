From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Sat, 14 Nov 2020 08:41:56 +0000
Message-ID: <91930.c727169071@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-727169071
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, do we want anything else now that 1.5.3 is packaged (:green_heart: @cstich) ? I think we:

1. Don't need `julia_13`
2. Can clean up the expressions a bit - not use the `shared.nix` file if it's not shared.

I did (2) along with the julia_10 fix in https://github.com/NixOS/nixpkgs/pull/103783. As for (1) I will need a bit of feedback.
