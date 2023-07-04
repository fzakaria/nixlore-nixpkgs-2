From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: enable cleanOnBoot by default
Date: Tue, 04 Jul 2023 07:00:55 +0000
Message-ID: <237759.c1619630616@nixpkgs.nixlore.dev>
In-Reply-To: <237759@nixpkgs.nixlore.dev>
References: <237759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237759#issuecomment-1619630616
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, a better default would be to

- clean /tmp/ at boot automatically
- don't use /tmp/ to build Nix derivations
