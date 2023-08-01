From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moderngl-window: 2.4.2 -> 2.4.4
Date: Tue, 01 Aug 2023 16:07:31 +0000
Message-ID: <245046.r1557362690@nixpkgs.nixlore.dev>
In-Reply-To: <245046@nixpkgs.nixlore.dev>
References: <245046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245046#pullrequestreview-1557362690
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine but please use `meta.broken = stdenv.isDarwin;` and drop the meta.platforms attribute. broken should be used when the package is supposed to work and platforms when the package is limited to a/set of platforms. also please change the pr name to match the commit message. this looks fine except for the nitpicks 
Package works fine and otherwise looks good.
