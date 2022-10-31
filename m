From: "Sintrastes" <Sintrastes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build fails to build gdal from source on WSL, nixpkgs 22.05
Date: Mon, 31 Oct 2022 19:08:28 +0000
Message-ID: <198161.c1297544114@nixpkgs.nixlore.dev>
In-Reply-To: <198161@nixpkgs.nixlore.dev>
References: <198161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198161#issuecomment-1297544114
X-GitHub-Login: Sintrastes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle If it'd be helpful, I can make a WIP PR for this with my changes.

Also, I noticed there's a `netcdfSupport` parameter in the gdal derivation. Were you thinking about something along similar lines for adding optional support for building the java bindings -- e.x. adding a `javaSupport ? false` parameter?
