From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ejabberd: 20.03 -> 20.04
Date: Wed, 17 Jun 2020 17:50:05 +0000
Message-ID: <90462.c645525294@nixpkgs.nixlore.dev>
In-Reply-To: <90462@nixpkgs.nixlore.dev>
References: <90462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90462#issuecomment-645525294
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey!

The test does not seems to enable `mod_disco` nor `mod_upload_http`. The issue is coming from there.

I'm having a look at it.

PS: Ofborg can now run the VM tests, you probably want to setup `passthru.tests` for this package to let the CI run those. It'll be simpler to see stuff breaking in the future. See https://github.com/NixOS/nixpkgs/blob/ec618a9120acb298e69afe9d02478722978781ec/pkgs/servers/xmpp/prosody/default.nix#L77
