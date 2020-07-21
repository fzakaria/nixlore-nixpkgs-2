From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udpt: 2017-09-27 -> 3.1.1
Date: Tue, 21 Jul 2020 12:24:55 +0000
Message-ID: <93586.r452399166@nixpkgs.nixlore.dev>
In-Reply-To: <93586@nixpkgs.nixlore.dev>
References: <93586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93586#pullrequestreview-452399166
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We usually drop `/usr` from the locations.

And generally, if this is an example config, maybe `$out/etc/udpt/udpt.toml` or `$out/share/udpt/udpt.toml` are more appropriate?
