From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoneminder: 1.34.9 -> 1.34.16
Date: Mon, 10 Aug 2020 06:49:28 +0000
Message-ID: <93192.c671191794@nixpkgs.nixlore.dev>
In-Reply-To: <93192@nixpkgs.nixlore.dev>
References: <93192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93192#issuecomment-671191794
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp, I do yes, but not upstream and not modularized either so tied pretty heavily to my setup here. I have created a gist with the package as well as the config here: https://gist.github.com/peterhoeg/01fe3ccb54cea4d9a437b9e8ffb3c55c

There are some hardcoded ids/passwords in there but everything is on a separate VLAN without any internet access, so that should be fine (besides, those are just default passwords anyway).
