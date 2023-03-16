From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: fix overriding rust flags on musl
Date: Thu, 16 Mar 2023 09:50:10 +0000
Message-ID: <221413.c1471628464@nixpkgs.nixlore.dev>
In-Reply-To: <221413@nixpkgs.nixlore.dev>
References: <221413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221413#issuecomment-1471628464
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the future we might want to consider creating a proper wrapper for rustc, since this would avoid building two different rustcs to produce dynamically vs statically linked binaries in pkgsCross.musl64 vs pkgsStatic.

Also see https://github.com/NixOS/nixpkgs/pull/211254 https://github.com/NixOS/nixpkgs/pull/176694 related to reducing the number of different rustc variants we have
