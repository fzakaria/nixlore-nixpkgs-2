From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyenv: init at 2.3.21
Date: Wed, 28 Jun 2023 03:34:47 +0000
Message-ID: <239499.c1610634656@nixpkgs.nixlore.dev>
In-Reply-To: <239499@nixpkgs.nixlore.dev>
References: <239499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239499#issuecomment-1610634656
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that we need to patch around the python build to actually use it on NixOS.
However, those using NixOS probably don't need pyenv, so it's fine now.
