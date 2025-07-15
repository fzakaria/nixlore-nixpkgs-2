From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mold: wrap so it can find system libraries
Date: Tue, 15 Jul 2025 22:36:00 +0000
Message-ID: <257158.c3075957016@nixpkgs.nixlore.dev>
In-Reply-To: <257158@nixpkgs.nixlore.dev>
References: <257158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257158#issuecomment-3075957016
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, I highlighted why `mold-wrapped` is better in many cases than `stdenvAdapters.useMoldLinker` [here](https://github.com/NixOS/nixpkgs/issues/215260#issuecomment-3067161637).
