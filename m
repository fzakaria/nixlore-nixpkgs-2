From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs: 2023-06-28 -> 2023-09-12
Date: Tue, 12 Sep 2023 05:37:43 +0000
Message-ID: <252348.c1715003388@nixpkgs.nixlore.dev>
In-Reply-To: <252348@nixpkgs.nixlore.dev>
References: <252348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252348#issuecomment-1715003388
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It just occurred to me that none of the initrd stuff matters as the test only modprobes after boot, only really applies to rootfs (like my machine).

I made a patch that adds all modules: https://github.com/YellowOnion/nixpkgs/commit/d7db5b5a498566c418f8623178241a2840b72bb8

I'm not sure how to test initrd though, I use `lz4` so I could probably test that part once I get my vanilla kernel working.
