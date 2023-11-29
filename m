From: "tx00100xt" <tx00100xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] serioussam: init at 1.10.6b
Date: Wed, 29 Nov 2023 20:57:29 +0000
Message-ID: <249156.c1832689193@nixpkgs.nixlore.dev>
In-Reply-To: <249156@nixpkgs.nixlore.dev>
References: <249156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249156#issuecomment-1832689193
X-GitHub-Login: tx00100xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I try to build it doesn't work with version 1.10.6b, probably because you didn't make a release for that one but only a tag. Did it work for you ?
>
Yes, everything works with the 1.10.6b tag. Building without release.
> But why did you need to patch the source code to make it search for libvorbis ? It already works by adding it to the LD_LIBRARY_PATH env var. Since these kind of things are things related to Nix, I don't think we should patch the source code if we can avoid it. Though I would need the advice of someone more experienced with nixpkgs than me about this.
>
I didn't know the sound worked. After the build was interrupted due to a checksum, I simply started making a new package.

There are no fundamental changes between version v1.10.6 and tag 1.10.6b. There are only commits for BSD platforms. The tag was made for them.

I think since the sound works, the simplest and most correct solution is to fix the checksum in the existing package.
