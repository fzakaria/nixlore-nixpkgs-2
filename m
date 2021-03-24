From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: 2.0.4 -> 2.0.6-rc1
Date: Wed, 24 Mar 2021 13:53:21 +0000
Message-ID: <115310.c805840600@nixpkgs.nixlore.dev>
In-Reply-To: <115310@nixpkgs.nixlore.dev>
References: <115310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115310#issuecomment-805840600
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *think* this broke the bootloader for me. I got `error: symbol 'grub_calloc' not found. Entering rescue mode...`. I won't try again but I think the issue is between master and nixos-unstable - probably between f5e8bdd07d1afaabf6b37afc5497b1e498b8046f...4787a38c707c36fd74e92abd6ad8ce0979f4a4f2

Edit: To clarify this meant I had to recover using a live system obviously - so I don't want to try this again if that's really the cause. But I think the error message strongly points at this grub update.
