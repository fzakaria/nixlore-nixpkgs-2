From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a nixpkgs-unstable-darwin channel
Date: Wed, 23 Dec 2020 20:10:59 +0000
Message-ID: <107466.c750455180@nixpkgs.nixlore.dev>
In-Reply-To: <107466@nixpkgs.nixlore.dev>
References: <107466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107466#issuecomment-750455180
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Important to consider is also what to do soon with the aarch64-based darwin builds. Another separate channel?

There is not a separate channel for aarch64-based linux builds, or is it?

I think having nixpkgs-unstable-darwin for both x86_64-darwin and aarch64-darwin would be enough. I'd be happy to fix packages that work on x86_64-darwin but are broken on aarch64-darwin to work on both platforms once the stdenv for aarch64-darwin is ready.

Edit: one thing that might be important: aarch64-darwin runners are able to build binaries also for x86_64-darwin via Rosetta2, so in this regard they are different when compared to aarch64-linux runners not being able to build binaries for x86_64-linux.
