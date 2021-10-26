From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests/k3s: add a single-node docker test, tweak the existing test
Date: Tue, 26 Oct 2021 01:02:46 +0000
Message-ID: <142706.c951461779@nixpkgs.nixlore.dev>
In-Reply-To: <142706@nixpkgs.nixlore.dev>
References: <142706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142706#issuecomment-951461779
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj they are very similar, and I could make an abstraction I s'pose, but I'm pretty okay with duplicating code for tests. I'm wary that trying to abstract them out would make them less readable and follow the existing test patterns a bit less.

If you feel strongly I can think about this more and see if I come up with something I like.
