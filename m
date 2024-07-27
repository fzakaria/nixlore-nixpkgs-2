From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Move `pam_fprintd.so` after `pam_unix.so`
Date: Sat, 27 Jul 2024 15:09:03 +0000
Message-ID: <171140.c2254174459@nixpkgs.nixlore.dev>
In-Reply-To: <171140@nixpkgs.nixlore.dev>
References: <171140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171140#issuecomment-2254174459
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would making an option in the fprint service to have password auth first be a better solution? it would be backwards compatible and still allow people to use the password first method without hacky workarounds
