From: "squirmy" <squirmy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XcodeGen
Date: Tue, 02 Apr 2024 10:18:29 +0000
Message-ID: <208816.c2031617889@nixpkgs.nixlore.dev>
In-Reply-To: <208816@nixpkgs.nixlore.dev>
References: <208816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208816#issuecomment-2031617889
X-GitHub-Login: squirmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well that's a bit interesting to me, because the only mac I have is on M2, and I have no access to x86 macs :) 

Ah! Then we must be consuming your flake differently!

Your [flake.nix](https://github.com/Endle/nur-packages/blob/master/flake.nix#L6) doesn't include `aarch64-darwin` so when I try to reference the packages for this system by `inputs.endle-nur.packages.aarch64-darwin` they don't exist. 

I did clone your repo and try it locally with the intent of submitting a PR but I ran into the above issue with the swift build failure. I'll come back and look at this again when that's sorted. There's no hurry :)
