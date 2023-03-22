From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proxychains not finding the correct config
Date: Wed, 22 Mar 2023 17:32:22 +0000
Message-ID: <136093.c1479987887@nixpkgs.nixlore.dev>
In-Reply-To: <136093@nixpkgs.nixlore.dev>
References: <136093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136093#issuecomment-1479987887
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found [proxychains-ng](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/tools/networking/proxychains-ng/default.nix) looks similar with [proxychains](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/proxychains.nix). However, <https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/proxychains.nix#L48-L135> defined many options while proxychains-ng doesn't have them. Should we provide same options for proxychains-ng?
