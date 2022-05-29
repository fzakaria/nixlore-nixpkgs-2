From: "Dettorer" <Dettorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Vimplugin update to fix coc
Date: Sun, 29 May 2022 18:05:38 +0000
Message-ID: <175324.c1140497676@nixpkgs.nixlore.dev>
In-Reply-To: <175324@nixpkgs.nixlore.dev>
References: <175324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175324#issuecomment-1140497676
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages fail to build because of https://github.com/rktjmp/lush.nvim/issues/89, I'll wait a bit for upstream to push a fix and may add my proposed patch (https://github.com/rktjmp/lush.nvim/pull/90) to nixpkgs if it takes too much time.

I also understand that the `cargoSha256` references may be an issue when updating plugin (I get that from https://github.com/NixOS/nixpkgs/pull/162815), but I'm not sure what to check myself to make sure I'm not breaking plugins that depend on rust.
