From: "rubenmoor" <rubenmoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Fri, 29 Jan 2021 02:18:21 +0000
Message-ID: <106857.c769528373@nixpkgs.nixlore.dev>
In-Reply-To: <106857@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#issuecomment-769528373
X-GitHub-Login: rubenmoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally got my setup to work. Thanks for your advice, @m1cr0man .

Indeed, I needed to set `security.acme.certs.<name>.group` to `nginx`, given my setup. With this, I too can confirm that this pull request works as intended.

Unrelated, but ultimately, I had configure `warp-tls` correctly using the chain settings (`tlsSettingsChain` in Haskell)
