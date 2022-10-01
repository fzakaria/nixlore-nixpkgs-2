From: "mabequinho" <mabequinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs docs for fetchzip don't explain how the hash is calculated.
Date: Sat, 01 Oct 2022 09:15:36 +0000
Message-ID: <98981.c1264303164@nixpkgs.nixlore.dev>
In-Reply-To: <98981@nixpkgs.nixlore.dev>
References: <98981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98981#issuecomment-1264303164
X-GitHub-Login: mabequinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


It helped me alot.
> Does https://nixos.wiki/wiki/Nix_Hash help? Especially https://nixos.wiki/wiki/Nix_Hash#What_exactly_is_hashed

Maybe just add some parentheses. IMHO it would be useful for new users like myself and it would not bloat the manual that much.
> The main difference between fetchurl and fetchzip (uses [nix-hash](https://nixos.wiki/wiki/Nix_Hash#What_exactly_is_hashed)) is in how they store the contents.
