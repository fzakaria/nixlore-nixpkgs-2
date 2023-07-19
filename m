From: "uuuvn" <uuuvn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Wed, 19 Jul 2023 18:09:16 +0000
Message-ID: <160289.c1642531091@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-1642531091
X-GitHub-Login: uuuvn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was hit by a similar problem (but copying files from host to a vds via remote nixos-rebuild). nix-collect-garbage on both host and vds did nothing but upgrading host's system did solved it
