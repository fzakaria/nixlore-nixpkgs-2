From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Do $PATH lookup in steam.desktop instead of hardcoding derivation
Date: Tue, 27 Oct 2020 16:32:35 +0000
Message-ID: <101859.r517908389@nixpkgs.nixlore.dev>
In-Reply-To: <101859@nixpkgs.nixlore.dev>
References: <101859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101859#pullrequestreview-517908389
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is in fact the correct way to go. Most application launches, with a couple exceptions, will make "launcher item" (I think in xfce), and it will have the hardcoded nix store path forever and you'd have to remove them

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
