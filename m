From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Fix message for `nix build` users as well
Date: Sat, 02 Oct 2021 17:00:20 +0000
Message-ID: <101367.c932784308@nixpkgs.nixlore.dev>
In-Reply-To: <101367@nixpkgs.nixlore.dev>
References: <101367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101367#issuecomment-932784308
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flakes is about improving purity so recommending `--impure` loooks like the opposite of what we want. Reimporting nixpkgs is s uperior solution IMO. Not sure how to communicate that, point at the nixflake wiki page with this solution described ?
