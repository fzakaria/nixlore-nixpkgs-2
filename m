From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks: explicitly set 'configurePlatforms = [ ];'
Date: Mon, 27 Jun 2022 09:31:26 +0000
Message-ID: <178689.c1167114071@nixpkgs.nixlore.dev>
In-Reply-To: <178689@nixpkgs.nixlore.dev>
References: <178689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178689#issuecomment-1167114071
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some rockspecs build C libraries via make or cmake e.g. https://luarocks.org/modules/xpol/rapidjson/0.7.1-1 so if luarocks could forward these flags, it may be useful ? 
Note that for the cmake libraries, it's best to build them via nix rather than via luarocks and then tell the lua library to use the nix library (it is recommended by the luarocks author too)
