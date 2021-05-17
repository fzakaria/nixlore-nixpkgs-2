From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Mon, 17 May 2021 18:28:28 +0000
Message-ID: <122158.c842539195@nixpkgs.nixlore.dev>
In-Reply-To: <122158@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#issuecomment-842539195
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me. I was able to build a rather large internal workspace using this method. I still want to look at the implementation in more detail but I can't do that tonight. Likely tomorrow. I also requested a review from @kolloch as he is usually also very knowledgeable in the area of cargo metadata.
