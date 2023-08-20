From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prusa-Slicer Printables.com integration is broken
Date: Sun, 20 Aug 2023 11:58:52 +0000
Message-ID: <246261.c1685265563@nixpkgs.nixlore.dev>
In-Reply-To: <246261@nixpkgs.nixlore.dev>
References: <246261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246261#issuecomment-1685265563
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<strike>I can reproduce this. Sadly th logging messages don't seem to be helpful and the last supported curl version doesn't easily build with the current curl derivation.

Interestingly the API of libcurl should be backwards compatible. The issue isn't the lib version but the build flags that are used when prusa-slicer builds its vendors dependencies. Those are in the `deps/curl` CMakefile in the prusa-slicer source.

I'm not sure when and if I have time to debug this. :/</strike>

See below, I was mistaken.
