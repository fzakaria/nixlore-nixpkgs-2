From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging Request] nextcloud-client-nautilus
Date: Thu, 24 Aug 2023 10:33:12 +0000
Message-ID: <187774.c1691429603@nixpkgs.nixlore.dev>
In-Reply-To: <187774@nixpkgs.nixlore.dev>
References: <187774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187774#issuecomment-1691429603
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, not sure if I should open a new issue. But I have the same problem: The Nextcloud client integration in Nautilus is not working. I have `nextcloud-client` and `gnome.nautilus-python` (Nautilus python extension API) installed on NixOS.

The file `/nix/store/wv61npymx8qz4c2521a3zhx1m83bg45v-nextcloud-client-3.8.2/share/nautilus-python/extensions/syncstate-Nextcloud.py` is part of the package `nextcloud-client`, so the Nautilus extension is there. But maybe in the wrong place?

I asked about this in the Matrix room and `@ulli:hrnz.li` wrote:
> the nextcloud-client derivation appears to put the file in the wrong directory
> 
> it is in `share/nautilus-python/extensionsrsyncstate-Nextcloud.py`, but it should be in `lib/nautilus/extensions-4`
