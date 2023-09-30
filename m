From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update/fcitx5 5.1.1
Date: Sat, 30 Sep 2023 08:20:47 +0000
Message-ID: <258161.c1741712876@nixpkgs.nixlore.dev>
In-Reply-To: <258161@nixpkgs.nixlore.dev>
References: <258161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258161#issuecomment-1741712876
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following command work for me.
`nix build --impure --expr 'with (builtins.getFlake "/home/vonfry/repos/nixpkgs").outputs.legacyPackages.x86_64-linux; fcitx5-with-addons.override { addons = [ fcitx5-rime ]; }'`
