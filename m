From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd: use filtered nixpkgs source
Date: Sat, 03 Dec 2022 00:56:15 +0000
Message-ID: <204178.c1335993415@nixpkgs.nixlore.dev>
In-Reply-To: <204178@nixpkgs.nixlore.dev>
References: <204178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204178#issuecomment-1335993415
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The next step would be to build the ISO using the flake

You may want to propagate `<flake>.outPath`. You might even salvage `config.path` from this:

 - https://github.com/NixOS/nixpkgs/pull/153594
