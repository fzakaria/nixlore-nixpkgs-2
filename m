From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hamlib: 3.3 -> 4.2
Date: Sun, 11 Jul 2021 20:12:06 +0000
Message-ID: <129950.c877854405@nixpkgs.nixlore.dev>
In-Reply-To: <129950@nixpkgs.nixlore.dev>
References: <129950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129950#issuecomment-877854405
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed `nativeBuildInputs` as per @r-rmcgibbo's suggestions.  I got the python bindings build working on apple silicon, so I've re-enabled it.  It turns out the `gettext` package is implicitly required when building python bindings.
