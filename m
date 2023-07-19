From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: add support for geolocation databases
Date: Wed, 19 Jul 2023 05:34:59 +0000
Message-ID: <244129.c1641444472@nixpkgs.nixlore.dev>
In-Reply-To: <244129@nixpkgs.nixlore.dev>
References: <244129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244129#issuecomment-1641444472
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't really find a nice way to make dae use other databases like sing-geoip.

`sing-geoip` isn't compatible with `dae`. It doesn't matter.  

Considering `nixpkgs` is also for non-NixOS systems, is the unit file work in that case?

Maybe adding a nixos module instead is a better choice.
