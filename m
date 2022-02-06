From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Sun, 06 Feb 2022 21:25:56 +0000
Message-ID: <158034.c1030917848@nixpkgs.nixlore.dev>
In-Reply-To: <158034@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#issuecomment-1030917848
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why not have it accept *only* paths, and have users who wish to use nix strings as a wordlist turn them into a path with writeFile themselves? presumably wordlists warrant being put into a dedicated file anyway, so that shouldn't be much of a loss.
