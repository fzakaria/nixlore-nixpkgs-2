From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: add @swc in separate directory
Date: Tue, 16 Feb 2021 17:29:56 +0000
Message-ID: <113294.c779996620@nixpkgs.nixlore.dev>
In-Reply-To: <113294@nixpkgs.nixlore.dev>
References: <113294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113294#issuecomment-779996620
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should go more in the direction then of a manager for expressions. As we have the Nix store, we should in this repo (and potentially also outside) have a store with expressions. Adding/removing a package manipulates the store of expressions. This gives you deduplication, and it will lower the amount of work that is needed to apply overrides, such as global overrides for security updates.
