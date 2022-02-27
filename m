From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: update script fixed
Date: Sun, 27 Feb 2022 05:09:58 +0000
Message-ID: <161906.r894461830@nixpkgs.nixlore.dev>
In-Reply-To: <161906@nixpkgs.nixlore.dev>
References: <161906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161906#pullrequestreview-894461830
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This overall looks good to me!

We could split out the `k3sServer` derivation into its own file if we wanted, which could allow using `nix-prefetch` for it too.

The whole `setKV` dance still seems a bit hacky compared to, say, generating a standalone file we could import with all the bits that change... but I guess there's maybe some other tradeoffs there too.
