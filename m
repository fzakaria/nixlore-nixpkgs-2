From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crawl fails to run
Date: Fri, 02 Sep 2022 14:46:40 +0000
Message-ID: <186799.c1235591900@nixpkgs.nixlore.dev>
In-Reply-To: <186799@nixpkgs.nixlore.dev>
References: <186799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186799#issuecomment-1235591900
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works for me:
`nix-shell -p crawlTiles --run crawl-tiles`

`nix-shell -p nix-info --run "nix-info -m"`
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11.20220813.b00aa8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(user): `""`
 - channels(root): `"nixpkgs-unstable-e9545762b032559c27d8ec9141ed63ceca1aa1ac"`
 - nixpkgs: `/nix/store/ip17r412b9by9nwb0ri0avrzhvv49ajc-source`
