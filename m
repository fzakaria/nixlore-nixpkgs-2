From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Wed, 24 Aug 2022 07:08:07 +0000
Message-ID: <188035.c1225290081@nixpkgs.nixlore.dev>
In-Reply-To: <188035@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#issuecomment-1225290081
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `buildGoApplication` also expected to work with packages that don't need to fetch modules, similar to `vendorSha256 = null`?

I hadn't tried that before, but it works fine since https://github.com/tweag/gomod2nix/pull/81.
