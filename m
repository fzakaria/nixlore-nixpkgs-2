From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: 4143 -> 4152; sublime4-dev: 4150 -> 4155
Date: Mon, 11 Sep 2023 22:43:50 +0000
Message-ID: <254560.c1714682115@nixpkgs.nixlore.dev>
In-Reply-To: <254560@nixpkgs.nixlore.dev>
References: <254560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254560#issuecomment-1714682115
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested that newly-added opening of webp files works. It does not appear to use dynamically linked libwebp so we cannot unvendor it (not listed by `ldd`), though.
