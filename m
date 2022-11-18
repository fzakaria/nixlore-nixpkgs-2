From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Sparrow Server
Date: Fri, 18 Nov 2022 17:17:42 +0000
Message-ID: <201784.c1320307272@nixpkgs.nixlore.dev>
In-Reply-To: <201784@nixpkgs.nixlore.dev>
References: <201784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201784#issuecomment-1320307272
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to mention a few things:

1. Other than some help with troubleshooting, Craig is not involved in the development nor maintenance of the Sparrow Nix package. He's a busy man, so we'll let him carry on and we'll take of the Nix package.
2. The Nix package is built from the Sparrow Linux distribution, not from the source code. Since Sparrow Server is distributed seperately, it would need to be developed as its own Nix package.
3. I can certainly lend a hand developing a package for Sparrow Server, but I will not be taking the lead simply because I won't be using Sparrow Server. I tend to only develop packages for which I have "skin in the game." I have experience packaging Java applications. I maintain the Sparrow and Bisq packages. So feel free to ask me questions as needed.

TIP: Building Gradle projects with Nix is a real PITA. Therefore, I recommend packaging the binary (Java bytecode) distribution instead.
