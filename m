From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sun, 29 May 2022 13:26:17 +0000
Message-ID: <120479.c1140449260@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1140449260
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so... i committed all suggestions. about now at least partially enabled tests for manim: there might be still work to do if we want to get all tests running. especially most failing tests need display. I tried to do it with `xvfb` but it didn't work. btw: are there any updates on the 'tests need display'-problem for general package development, like a go-to-way or best-practice? I think if you wanted to use nixosTests to perfrom the graphics tests one would have to literally include all the failing graphics tests in the `/nixos/tests/manim` or something  and set up a complete pytest-environment... from searching `nixos/tests` i could see that this hasn't been done before.
