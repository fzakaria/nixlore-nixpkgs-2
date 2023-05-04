From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs_14: is EOL on 2023-04-30, nodejs_16: goes EOL during 23.05 release
Date: Thu, 04 May 2023 23:13:14 +0000
Message-ID: <229910.c1535516743@nixpkgs.nixlore.dev>
In-Reply-To: <229910@nixpkgs.nixlore.dev>
References: <229910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229910#issuecomment-1535516743
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Head's up. Your package is using `nodejs_14`, which we are going to mark vulnerable (because EOL) before the 23.05 branch-off.

And remember that there is now `buildNpmPackage`, that can be used to build npm projects (those with a `package-lock.json` lockfile).

- isso
  - https://github.com/NixOS/nixpkgs/pull/233399
- onlykey @kalbasit 
- ldgallery @pacien 
- ntfy-sh @arjan-s 
  - https://github.com/NixOS/nixpkgs/pull/230188
- botamusique @infinisil 
  - https://github.com/NixOS/nixpkgs/pull/230092
- airfield @offlinehacker 
  - https://github.com/NixOS/nixpkgs/pull/232907
- vadmicn.vscode-lldb @superherointj 
  - https://github.com/NixOS/nixpkgs/pull/233133
- archisteamfarm @legendofmiracles 
  - https://github.com/NixOS/nixpkgs/pull/230560
- spacegun @kampka 
  - #232957
- matrix-recorder @7c6f434c 
  - #233244
- cz-cli @lovesegfault 
  - https://github.com/NixOS/nixpkgs/pull/232846
- base16-builder @garbas 
  - #231069
- mjolnir @jojosch
  - #232017 
- psitransfer @hyshka 
  - https://github.com/NixOS/nixpkgs/pull/230392
- ethercalc @iblech 
  - https://github.com/NixOS/nixpkgs/pull/231102
- whitebophir @iblech 
  - https://github.com/NixOS/nixpkgs/pull/231093
- haste-server @mkg20001 
  - https://github.com/NixOS/nixpkgs/pull/230502
- navidrome @squalus
  - #229953 
- jellyfin @nyanloutre @minijackson @purcell @jojosch 
  - https://github.com/NixOS/nixpkgs/pull/230474
- mx-puppet-discord @expipiplus1 
- ariang @Stunkymonkey
  - https://github.com/NixOS/nixpkgs/pull/230204
- newman @freezeboy 
  - https://github.com/NixOS/nixpkgs/pull/233154
- elm @turbomack @jonringer 
  - https://github.com/NixOS/nixpkgs/pull/230184
  - https://github.com/NixOS/nixpkgs/pull/230543
