From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.31.0 -> 0.33.0
Date: Tue, 22 Aug 2023 08:12:16 +0000
Message-ID: <250588.c1687694562@nixpkgs.nixlore.dev>
In-Reply-To: <250588@nixpkgs.nixlore.dev>
References: <250588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250588#issuecomment-1687694562
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked a bit more the problem and it seems that with the latest release, they are patching the source of openssl in order to use 3.1 instead of 1.1
cargo doesn't like that with vendored dependencies.
I've opened https://github.com/vectordotdev/vector/issues/18339 upstream to discuss the issue.
I'm leaving this as draft for now.
