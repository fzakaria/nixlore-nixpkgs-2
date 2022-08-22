From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "dig" not in PATH after nix-shell -p bind
Date: Mon, 22 Aug 2022 06:08:16 +0000
Message-ID: <187805.c1221883385@nixpkgs.nixlore.dev>
In-Reply-To: <187805@nixpkgs.nixlore.dev>
References: <187805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187805#issuecomment-1221883385
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You do get it by `nix-shell -p bind.dnsutils` or `nix-shell -p dnsutils`.  (Yes, this case is confusing.)
