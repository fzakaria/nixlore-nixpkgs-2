From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-mainline: 844 -> 882
Date: Tue, 18 Jan 2022 18:44:07 +0000
Message-ID: <155091.c1015715598@nixpkgs.nixlore.dev>
In-Reply-To: <155091@nixpkgs.nixlore.dev>
References: <155091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155091#issuecomment-1015715598
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’d have liked to also bump the EA version, but newer versions currently don’t build (errors during build of SDL2 external). This is not caused by upstream Yuzu development (their newer versions build without problems), but rather by the packaging of pineapple-ea. I tried to get newer EA versions to build, but sadly did not succeed. Any help/pointers to what would need to be changed in the derivation or if this certainly is a problem with pineapple’s packaging that would need fixing on their end would be appreciated.
