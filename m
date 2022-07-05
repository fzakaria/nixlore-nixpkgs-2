From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bup: allow disabling web support; disable on aarch64-darwin due to #172397
Date: Tue, 05 Jul 2022 13:06:19 +0000
Message-ID: <179924.c1175038290@nixpkgs.nixlore.dev>
In-Reply-To: <179924@nixpkgs.nixlore.dev>
References: <179924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179924#issuecomment-1175038290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was only looking at runtime packages. This means it is somewhere a checkInput only like here https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/twisted/default.nix#L122-L138

I would suggest to rather disable pyopenssl tests on darwin than this workaround here.
