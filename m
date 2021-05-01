From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Sat, 01 May 2021 14:43:16 +0000
Message-ID: <121391.c830643490@nixpkgs.nixlore.dev>
In-Reply-To: <121391@nixpkgs.nixlore.dev>
References: <121391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121391#issuecomment-830643490
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, put since hackage2nix expects it to be unpacked we don‘t have a choice, do we?

At least this way people using callHackage don‘t need to unpack it. Only people who run the regenerate script.
