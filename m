From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update alsa packages
Date: Mon, 20 Dec 2021 02:03:55 +0000
Message-ID: <151357.c997529559@nixpkgs.nixlore.dev>
In-Reply-To: <151357@nixpkgs.nixlore.dev>
References: <151357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151357#issuecomment-997529559
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you can add `"CC_FOR_BUILD=${buildPackages.stdenv.cc}/bin/cc"` to `configureFlags` (and maybe add `depsBuildBuild = [ buildPackages.stdenv.cc ];`, but I don't know if that's needed).
