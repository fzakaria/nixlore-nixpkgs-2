From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: native riscv64-linux: error: cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')
Date: Sat, 22 Mar 2025 17:47:50 +0000
Message-ID: <231537.c2745384196@nixpkgs.nixlore.dev>
In-Reply-To: <231537@nixpkgs.nixlore.dev>
References: <231537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231537#issuecomment-2745384196
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC strikes back: [now](https://github.com/NixOS/nixpkgs/commit/be4d27febe7776aac010f1ce11e1ff1f60f09bdd) pip depends on sphinx-issues, which depends on pandoc/GHC and we need pip for a a lot of packages...
