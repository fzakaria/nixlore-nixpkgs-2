From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geos: 3.10.2 -> 3.11.0
Date: Mon, 18 Jul 2022 18:38:42 +0000
Message-ID: <181988.c1188092224@nixpkgs.nixlore.dev>
In-Reply-To: <181988@nixpkgs.nixlore.dev>
References: <181988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181988#issuecomment-1188092224
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the failing test suite, we'll probably want to apply https://github.com/shapely/shapely/commit/21c8e8a7909e7fb3cce6daa5c5b8284ac927fcb0 as well to shapely to correctly deal with another change in GEOS 3.11.

Edit: this change only affects the tests, so disabling the tests makes this irrelevant.
