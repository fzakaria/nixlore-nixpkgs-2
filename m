From: "Endle" <Endle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XcodeGen
Date: Tue, 02 Apr 2024 14:28:05 +0000
Message-ID: <208816.c2032195325@nixpkgs.nixlore.dev>
In-Reply-To: <208816@nixpkgs.nixlore.dev>
References: <208816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208816#issuecomment-2032195325
X-GitHub-Login: Endle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your [flake.nix](https://github.com/Endle/nur-packages/blob/master/flake.nix#L6) doesn't include `aarch64-darwin` so when I try to reference the packages for this system by `inputs.endle-nur.packages.aarch64-darwin` they don't exist.

Thank you so much for catching it! I didn't know that the list of platforms can be configured in flake.nix before your words.



> I ran into the above issue with the swift build failure

I guess that the swift build failure would block xcodegen. Thank you for sharing it.
