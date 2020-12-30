From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next (with gcc 10, binutils 2.34 and autoconf 2.70)
Date: Wed, 30 Dec 2020 01:28:51 +0000
Message-ID: <107783.c752295960@nixpkgs.nixlore.dev>
In-Reply-To: <107783@nixpkgs.nixlore.dev>
References: <107783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107783#issuecomment-752295960
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting https://gitlab.freedesktop.org/mesa/mesa/-/commit/af8d488ea5e13219c67c132a3edfa2e7a698746d is sufficient to build mesa on darwin. Possibly the cross-platform memstream API it introduced requires a newer macOS SDK.
