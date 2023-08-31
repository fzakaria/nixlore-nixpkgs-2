From: "kalebpace" <kalebpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balena-cli: 16.7.6 -> 17.0.0; Build from source
Date: Thu, 31 Aug 2023 06:22:29 +0000
Message-ID: <252281.c1700433139@nixpkgs.nixlore.dev>
In-Reply-To: <252281@nixpkgs.nixlore.dev>
References: <252281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252281#issuecomment-1700433139
X-GitHub-Login: kalebpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kalebpace could you try it now? I added the `udev` dependency on the condition `!stdenv.isDarwin`

Results of `nix build .#balena-cli`
https://github.com/NixOS/nixpkgs/assets/5586615/6310b480-51ec-41ac-b115-08b400656eb8
