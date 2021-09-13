From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: fix cross
Date: Mon, 13 Sep 2021 10:54:20 +0000
Message-ID: <137637.r752598091@nixpkgs.nixlore.dev>
In-Reply-To: <137637@nixpkgs.nixlore.dev>
References: <137637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137637#pullrequestreview-752598091
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree with this change. My reason for choosing the runtime shell was to be 100% sure it would be the same shell as the one running the activation script. But I see how that breaks cross building now :/

Reviewed-by: dasJ <dasJ@users.noreply.github.com>
