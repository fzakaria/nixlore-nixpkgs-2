From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Mon, 23 Nov 2020 22:05:35 +0000
Message-ID: <95903.c732453063@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-732453063
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the LLVM triple we do have a way to disambiguate:
> 
> aarch64-apple-ios
> 
> vs.
> 
> aarch64-apple-darwin
> 
> Which is even more confusing, since iOS is technically still using the Darwin kernel! But nevermind that, I suspect this distinction will get even more blurred with Mac Catalyst. I'd be interested if you can just execute an iOS binary from CLI on the DTK.

We should be able to use `aarch64-apple-ios` and `aarch64-apple-macos`. See https://github.com/NixOS/nixpkgs/blob/f7876c6bbffa47b2471c12c8889851aedf71155f/lib/systems/parse.nix#L273-L275
I guess now is time to pull the trigger!
