From: "networkhermit" <networkhermit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install ignores custom substituters
Date: Wed, 31 Jan 2024 02:51:40 +0000
Message-ID: <209819.c1918278576@nixpkgs.nixlore.dev>
In-Reply-To: <209819@nixpkgs.nixlore.dev>
References: <209819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209819#issuecomment-1918278576
X-GitHub-Login: networkhermit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems during the first installation one need to use `sudo nixos-install --option substituters https://example.com` for the custom substituters to take effect.
