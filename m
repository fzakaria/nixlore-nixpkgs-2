From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: 50.0.2 -> 51.0.1
Date: Sun, 13 Dec 2026 23:44:27 +0000
Message-ID: <602068.c7682824888@nixpkgs.nixlore.dev>
In-Reply-To: <602068@nixpkgs.nixlore.dev>
References: <602068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602068#issuecomment-7682824888
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have not done super comprehensive testing, but while testing openssl 4, found that this breaks at least `trustme` ([unmerged upstream pr](https://redirect.github.com/python-trio/trustme/pull/732)), which may be of note
