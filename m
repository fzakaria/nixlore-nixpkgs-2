From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] super-slicer.stable: 2.3.56.8 -> 2.3.56.9
Date: Sun, 19 Sep 2021 07:44:03 +0000
Message-ID: <136962.r758120837@nixpkgs.nixlore.dev>
In-Reply-To: <136962@nixpkgs.nixlore.dev>
References: <136962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136962#pullrequestreview-758120837
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It seems that ```dontStrip = true;``` is superfluous when using ```separateDebugInfo = true;```, e.g. from the usage in pkgs/development/libraries/glibc/default.nix. I'm not sure if this even skips stripping the binaries, e.g. still increasing the file size. I think it would be best to remove ```dontStrip```

Sorry, I didn't catch this in the previous review.

I've successfully sliced a model with both versions, so besides the issue above it looks good. :)
