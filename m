From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: touchpad stopped working upgrading from 21.11 -> 22.05
Date: Mon, 13 Jun 2022 18:20:43 +0000
Message-ID: <177311.c1154236306@nixpkgs.nixlore.dev>
In-Reply-To: <177311@nixpkgs.nixlore.dev>
References: <177311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177311#issuecomment-1154236306
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was able to get it working by pointing 
```
hardware.bluetooth.package = pkgs.oldstable.bluezFull;
```
where oldstable is 21.11
