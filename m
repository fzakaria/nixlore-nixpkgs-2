From: "JoshVanL" <JoshVanL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmctl: fix version encoded inside binary
Date: Wed, 03 Aug 2022 12:03:09 +0000
Message-ID: <184978.c1203859415@nixpkgs.nixlore.dev>
In-Reply-To: <184978@nixpkgs.nixlore.dev>
References: <184978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184978#issuecomment-1203859415
X-GitHub-Login: JoshVanL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj I have added an `update.sh` which is based on the [fluxcd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/fluxcd/update.sh) one. You can test the script by changing the version from `v1.9.1` to something lower like `v1.8.0`,  and running the script.


Let me know if this is the approach we want to go in. I am quite keen on having the commit has in the version output to have consistency in the releases version.
