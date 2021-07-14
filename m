From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plausible: Fix shell scripting errors, runtime fixes
Date: Wed, 14 Jul 2021 01:43:19 +0000
Message-ID: <130062.c879519489@nixpkgs.nixlore.dev>
In-Reply-To: <130062@nixpkgs.nixlore.dev>
References: <130062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130062#issuecomment-879519489
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking of a nix assert. But in your case you don't want to put those variables in the nix store right? So no assertions is fine probably.

Out of curiosity what solution did you end up with ? Something like agenix or sops2nix ?
