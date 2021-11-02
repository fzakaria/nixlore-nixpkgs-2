From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Tue, 02 Nov 2021 08:18:20 +0000
Message-ID: <144197.c957192390@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-957192390
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Thanks for the ping! The Nix binding packages, `haskellPackages.hercules-ci-cnix-*`, that are used by Cachix and Hercules CI are prepared for Nix 2.4 compatibility, so they can be switched very very soon, but considering that you've already pinned it to Nix 2.3, it seems best to speed up the Nix update itself and to have a transitional revision of Nixpkgs.
I can take care of that part of the upgrade in a follow-up PR.
