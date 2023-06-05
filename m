From: "dheater" <dheater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zellij stopped working
Date: Mon, 05 Jun 2023 02:00:38 +0000
Message-ID: <216961.c1575927078@nixpkgs.nixlore.dev>
In-Reply-To: <216961@nixpkgs.nixlore.dev>
References: <216961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216961#issuecomment-1575927078
X-GitHub-Login: dheater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also seeing this issue on Mac with `0.36.0` and I also do not have a `$HOME/cache/zellij`.  Fixed for now by reverting to `0.35.2` by running:
` nix-env -iA zellij -f https://github.com/NixOS/nixpkgs/archive/8ad5e8132c5dcf977e308e7bf5517cc6cc0bf7d8.tar.gz`
