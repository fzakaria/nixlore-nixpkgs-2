From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages: init hsd, hs-airdrop, hs-client
Date: Tue, 17 Nov 2020 12:28:48 +0000
Message-ID: <98725.c728895065@nixpkgs.nixlore.dev>
In-Reply-To: <98725@nixpkgs.nixlore.dev>
References: <98725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98725#issuecomment-728895065
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this is unavoidable due to the way node packaging is done in nixpkgs. The source of the huge diff is `node-packages.nix`, which is generated automatically by this script here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/generate.sh
