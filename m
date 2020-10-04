From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: use mountpoint as store
Date: Sun, 04 Oct 2020 10:22:51 +0000
Message-ID: <99493.c703234269@nixpkgs.nixlore.dev>
In-Reply-To: <99493@nixpkgs.nixlore.dev>
References: <99493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99493#issuecomment-703234269
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ncfavier Glad you got it sorted out. Just to make sure I'm understanding correctly: does this fix the issue you were having?

Yes, I was able to install the flake after adding `--impure` to the `nix build` invocation.
