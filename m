From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deterministic-uname: init
Date: Thu, 26 Jan 2023 20:16:52 +0000
Message-ID: <210102.c1405597871@nixpkgs.nixlore.dev>
In-Reply-To: <210102@nixpkgs.nixlore.dev>
References: <210102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210102#issuecomment-1405597871
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be awesome if this could be used in low-level packages (perl for example, adding `deterministic-uname` to `nativeBuildInputs` triggers infinite recursion) to build NixOS for armv7l-linux on aarch64 machines without [patching the kernel](https://github.com/nix-community/aarch64-build-box/pull/133).
