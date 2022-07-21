From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visidata: add runtime dependency of clipboard commands
Date: Thu, 21 Jul 2022 16:26:06 +0000
Message-ID: <182011.c1191696135@nixpkgs.nixlore.dev>
In-Reply-To: <182011@nixpkgs.nixlore.dev>
References: <182011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182011#issuecomment-1191696135
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially off-topic, if anyone runs into copy-pasting type issues with visidata, be sure to update xclip before assuming it's a visidata bug. Upstream stopped doing point releases so the version in nixpkgs is 8 years behind:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/xclip/default.nix
https://github.com/astrand/xclip/commits/master
