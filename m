From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pip: make reproducible
Date: Sun, 01 Nov 2020 20:15:32 +0000
Message-ID: <102222.c720144905@nixpkgs.nixlore.dev>
In-Reply-To: <102222@nixpkgs.nixlore.dev>
References: <102222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102222#issuecomment-720144905
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This seems to have regressed things pretty early in the chain, `nix-build -A nss` now fails:~~

I was wong. it's #102156.
