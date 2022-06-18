From: "mehmooda" <mehmooda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: cargo: Use rustc and cargo built on Build for cross-compiling
Date: Sat, 18 Jun 2022 09:22:07 +0000
Message-ID: <176694.c1159405353@nixpkgs.nixlore.dev>
In-Reply-To: <176694@nixpkgs.nixlore.dev>
References: <176694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176694#issuecomment-1159405353
X-GitHub-Login: mehmooda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TIL: if you ln -s a directory straight onto the output, it works when nix is installed single user but fails when nix is running as a daemon due to it trying to chown the existing directory. Using lndir instead works.
