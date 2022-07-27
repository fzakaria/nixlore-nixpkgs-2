From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Wed, 27 Jul 2022 16:31:02 +0000
Message-ID: <183072.c1196983462@nixpkgs.nixlore.dev>
In-Reply-To: <183072@nixpkgs.nixlore.dev>
References: <183072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183072#issuecomment-1196983462
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, 32ca89a351f9d86e525d130dd879b708dc081e40 should get us back to ~~O(1)~~ the same complexity as [`Bindings::get()`](https://github.com/NixOS/nix/blob/280543933507839201547f831280faac614d0514/src/libexpr/attr-set.hh#L72) and be as lazy as possible.
