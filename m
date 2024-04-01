From: "squirmy" <squirmy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XcodeGen
Date: Mon, 01 Apr 2024 06:59:44 +0000
Message-ID: <208816.c2029273649@nixpkgs.nixlore.dev>
In-Reply-To: <208816@nixpkgs.nixlore.dev>
References: <208816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208816#issuecomment-2029273649
X-GitHub-Login: squirmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Endle , I gave this a shot today but ran into a couple of issues:
1. Your flake doesn't support `aarch64-darwin`
2. Once I enabled support for it, I ran into this issue: https://github.com/NixOS/nixpkgs/issues/295322

Another thing I noticed that other swift derivations:
1. Use `swift` and `swiftpm` as nativeBuildInputs
2. Use `swiftpm2nix` to create a nix file for the deps.

More information on this can be found [here](https://github.com/NixOS/nixpkgs/blob/559cda20def9c71765e4557a87d38c9ecc908937/doc/languages-frameworks/swift.section.md?plain=1#L15).

I was going to make some updates, but the issue i mentioned above with Swift is getting in my way on arm. I also don't have Swift experience, but In the future I'd be happy to test it out on ARM if you've not got access to that.
