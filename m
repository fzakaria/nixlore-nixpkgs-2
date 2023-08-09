From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `NIXPKGS_ALLOW_UNFREE` doesn't work with `nix shell`
Date: Wed, 09 Aug 2023 03:55:51 +0000
Message-ID: <248037.c1670614116@nixpkgs.nixlore.dev>
In-Reply-To: <248037@nixpkgs.nixlore.dev>
References: <248037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248037#issuecomment-1670614116
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried passing `--impure` as suggested in error message?

https://github.com/NixOS/nixpkgs/blob/43b03482680169dab7ed2f60f370fb23178cbd78/pkgs/stdenv/generic/check-meta.nix#L155-L157
