From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] imagemagick: 7.1.0-57 -> 7.1.0-60
Date: Sun, 29 Jan 2023 20:46:03 +0000
Message-ID: <212205.c1407765439@nixpkgs.nixlore.dev>
In-Reply-To: <212205@nixpkgs.nixlore.dev>
References: <212205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212205#issuecomment-1407765439
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PS: I'd rather remove the `write.t` test temporarily and make sure the failure is reported here on nixpkgs, hoping that somebody can fix that, rather than breaking `Image::Magick` altogether. One thing to know: if you add `makeFlags = "TEST_VERBOSE=1"`, you'll get more detailed output from the tests.

> I would prefer if someone's who's familiar with Perl did that?

I can give it a try but I can't promise too much time at the moment! @erictapen would you be able to help with this?
