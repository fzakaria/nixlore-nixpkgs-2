From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mold: 0.9.3 -> 0.9.6
Date: Wed, 29 Sep 2021 16:09:31 +0000
Message-ID: <139920.c930321514@nixpkgs.nixlore.dev>
In-Reply-To: <139920@nixpkgs.nixlore.dev>
References: <139920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139920#issuecomment-930321514
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this will need some darwin testing? or would we drop darwin from platforms?

> Note that mold 0.9.4 can't be built on Darwin per se, and even if you can, it can't be used to create macOS binaries. It can only create ELF (Linux) binaries. So you can use it for cross compilation but not for macOS native development.

https://github.com/NixOS/nixpkgs/pull/131830#issuecomment-913324672
