From: "darichey" <darichey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.parcel: fix
Date: Tue, 02 Aug 2022 21:42:53 +0000
Message-ID: <184901.c1203242522@nixpkgs.nixlore.dev>
In-Reply-To: <184901@nixpkgs.nixlore.dev>
References: <184901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184901#issuecomment-1203242522
X-GitHub-Login: darichey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this requires adding `node-gyp-build-optional-packages` to `node-packages.json`, but regenerating nodePackages is currently blocked by https://github.com/xtuc/webassemblyjs/issues/1132 (also related: https://github.com/NixOS/nixpkgs/pull/180181)
