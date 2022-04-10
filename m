From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: patch certificate CN verification
Date: Sun, 10 Apr 2022 15:17:49 +0000
Message-ID: <167993.c1094295467@nixpkgs.nixlore.dev>
In-Reply-To: <167993@nixpkgs.nixlore.dev>
References: <167993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167993#issuecomment-1094295467
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, done.

Somehow we managed to order this the wrong way.  The temporary disablement would still make sense on master, as it only rebuilds a package that fails anyway without the fix (+ transitive failures and rebuilds).    So if someone wants to pursue that, but either way I'd hope that this gets to master fast as well (in 2-3 days).
