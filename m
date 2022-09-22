From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "rustc: build with jemalloc"
Date: Thu, 22 Sep 2022 07:20:18 +0000
Message-ID: <192328.c1254628145@nixpkgs.nixlore.dev>
In-Reply-To: <192328@nixpkgs.nixlore.dev>
References: <192328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192328#issuecomment-1254628145
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though Go hasn't had any issues with this, AFAIK?

Don't think there has been any issues but may not be a useful indicator, relatively few go packages use sdk features that aren't already propagated by go (and it only uses a couple).

At the moment I think merging this PR is probably the least bad option, for the next staging cycle we can try switching to the newer sdk or finding a jemalloc fix.
