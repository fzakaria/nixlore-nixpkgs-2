From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable PIE by default
Date: Fri, 20 Sep 2024 08:30:25 +0000
Message-ID: <252310.c2363165291@nixpkgs.nixlore.dev>
In-Reply-To: <252310@nixpkgs.nixlore.dev>
References: <252310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252310#issuecomment-2363165291
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC seems to work after applying https://github.com/NixOS/nixpkgs/commit/a5e76fb8ad7f5e9eaccf5d92ff279cc28fffea9a
However the correct fix would be to somehow make it build with PIE :thinking:
