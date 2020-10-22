From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia-mono: 0.018 -> 0.022
Date: Thu, 22 Oct 2020 17:27:14 +0000
Message-ID: <101062.c714644374@nixpkgs.nixlore.dev>
In-Reply-To: <101062@nixpkgs.nixlore.dev>
References: <101062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101062#issuecomment-714644374
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also thinks like caching can mask nondeterminism issues / changed upstream sources or data, because you will just just download the old version from the cache (when the hash was still valid)
