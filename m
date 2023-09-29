From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Fri, 29 Sep 2023 14:55:49 +0000
Message-ID: <256638.c1741025023@nixpkgs.nixlore.dev>
In-Reply-To: <256638@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#issuecomment-1741025023
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to disable `cryptsetup` tests, since the `util-linux` changes broke them. I am unsure if we can merge this since we are breaking this.

The tests are fine, it's a bcachefs bug I think, I hit it myself, but it compiled fine on my XFS VPS, and @RaitoBezarius 's system.
