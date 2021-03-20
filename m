From: "PureTryOut" <PureTryOut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pure-maps: init at 2.6.0
Date: Sat, 20 Mar 2021 16:31:36 +0000
Message-ID: <107836.c803400226@nixpkgs.nixlore.dev>
In-Reply-To: <107836@nixpkgs.nixlore.dev>
References: <107836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107836#issuecomment-803400226
X-GitHub-Login: PureTryOut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thra11 I noticed Repology said mapbox-gl-native was of a higher version in NixOS than in Alpine Linux (where I maintain it) and I was wondering why since I was pretty sure I packaged the latest version (1.6.0). It seems NixOS packages some random commit and defines it's own version of the package?
Why do you guys do this? Why not just take 1.6.0? It works fine with Pure-maps, you just [need some patches](https://git.alpinelinux.org/aports/tree/testing/mapbox-gl-native?h=master). Patch number 1 and 3 we use in Alpine are being upstreamed as well.
