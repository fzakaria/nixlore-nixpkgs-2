From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: make config path configurable
Date: Fri, 26 Nov 2021 20:51:57 +0000
Message-ID: <131356.c980431193@nixpkgs.nixlore.dev>
In-Reply-To: <131356@nixpkgs.nixlore.dev>
References: <131356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131356#issuecomment-980431193
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried symbolically linking the file into place in a pre-script, but for some adguardhome doesn't seem to accept that, and gives me the setup wizard when I start it with a symlink in place.

Can we start with a discussion upstream on why that might be? Sounds like it could be a "bug" (or feature request).
