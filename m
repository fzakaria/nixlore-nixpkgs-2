From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] nss: 3.72 -> 3.73, fix CVE-2021-43527
Date: Thu, 02 Dec 2021 01:52:09 +0000
Message-ID: <148228.c984219406@nixpkgs.nixlore.dev>
In-Reply-To: <148228@nixpkgs.nixlore.dev>
References: <148228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148228#issuecomment-984219406
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, ceph wasn't such a great pick as its tests are broken on 21.11 (and unstable). 

https://hydra.nixos.org/build/159982916
https://hydra.nixos.org/build/159983734
https://hydra.nixos.org/build/159983655
