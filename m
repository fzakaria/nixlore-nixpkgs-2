From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] anbox: unbreak
Date: Sun, 10 Sep 2023 12:31:53 +0000
Message-ID: <253146.c1712802181@nixpkgs.nixlore.dev>
In-Reply-To: <253146@nixpkgs.nixlore.dev>
References: <253146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253146#issuecomment-1712802181
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is just that build.anbox.io is dead too, only the x86_64 test works because the image has been saved by cache.nixos.org. There's not much I can do besides replacing them with the postmarket OS version: the ARM images aren't even on the internet archive.

Anyway, both x86 and ARM were broken before this PR, so it's not a big deal.
