From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config: drop versioned emacsPackages alias
Date: Sat, 15 Oct 2022 15:51:59 +0000
Message-ID: <151829.c1279771366@nixpkgs.nixlore.dev>
In-Reply-To: <151829@nixpkgs.nixlore.dev>
References: <151829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151829#issuecomment-1279771366
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis What are your plans on the `emacsPackages` alias? IIRC it was added for the benefit of Hydra and is not guaranteed to stick around?

Maybe we should re-create it in `packages-config.nix` to make sure it will stay around and it also works for older NixOS releases and the benefit of nixos-search.
