From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: replace defunct git://github.com urls with https://
Date: Fri, 25 Mar 2022 12:58:59 +0000
Message-ID: <165691.c1079003985@nixpkgs.nixlore.dev>
In-Reply-To: <165691@nixpkgs.nixlore.dev>
References: <165691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165691#issuecomment-1079003985
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

frab also references git://github.com but it seems that frab was removed in 6fa3728805f04ec367b8f42ba3d3fc77e3d96513 a long time ago. @Mic92 can you shed some light on why the folder `pkgs/servers/web-apps/frab/` and its contents exist even though you deleted the default.nix in 6fa3728805f04ec367b8f42ba3d3fc77e3d96513?
