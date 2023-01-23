From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hermit-rr: init at unstable-2022.12.22
Date: Mon, 23 Jan 2023 16:45:59 +0000
Message-ID: <212278.c1400656522@nixpkgs.nixlore.dev>
In-Reply-To: <212278@nixpkgs.nixlore.dev>
References: <212278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212278#issuecomment-1400656522
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently a draft, because most notably I am uneasy about `RUSTC_BOOTSTRAP = 1` to work around the Rust compilers enforcement of nightly.

Please note that this package also will not work in a virtualized environment since it needs to intercept CPUID instructions.
