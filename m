From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs29: 29.1-rc1 -> 29.1
Date: Sun, 30 Jul 2023 10:34:50 +0000
Message-ID: <246169.c1657103475@nixpkgs.nixlore.dev>
In-Reply-To: <246169@nixpkgs.nixlore.dev>
References: <246169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246169#issuecomment-1657103475
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: I have not built the package, I have low spec hardware.
> 
> I just wanted to bump the update quickly, so I just changed the name and got the hash from running:
> 
> `nix-prefetch-url "https://git.savannah.gnu.org/cgit/emacs.git/snapshot/emacs-29.1.tar.gz"`
> 
> Let me know if there is some mistake or some major changes, as to take more steps, rather than simple name change, so I can close this PR.

For `hash` attribute, value needs to be in [SRI format](https://en.wikipedia.org/wiki/Subresource_Integrity), which you can [fetch using this](https://discourse.nixos.org/t/why-does-nix-prefetch-url-not-return-hashes-in-sri-format/18271/4).
