From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gnome: Try to reduce output closure
Date: Wed, 13 Oct 2021 20:02:03 +0000
Message-ID: <141533.c942674371@nixpkgs.nixlore.dev>
In-Reply-To: <141533@nixpkgs.nixlore.dev>
References: <141533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141533#issuecomment-942674371
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, this gets GNOME iso (`nix-build nixos/release.nix -A iso_gnome`) from 2166128640 to 2153693184. That is not very much (12 MiB) unfortunately.
