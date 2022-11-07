From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Mon, 07 Nov 2022 10:06:20 +0000
Message-ID: <198470.r1170108001@nixpkgs.nixlore.dev>
In-Reply-To: <198470@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#pullrequestreview-1170108001
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Apart from two nitpicks and the default for `enableBrokenCiphersForSSE` it looks fine, so I'll give my (tentative) approval (please don't merge yet, we should resolve these things first!).

I'd also test whether I can trigger any data corruption with openssl3 (by simulating an upgrade from a Nextcloud on 22.05 to master with SSE enabled), then we have at least **some** datapoints.

Finally, big thanks @RaitoBezarius for tackling this and your patience throughout all the feedback cycles :)

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
