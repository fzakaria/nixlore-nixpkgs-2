From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscodium: 1.67.2 -> 1.68.0
Date: Wed, 15 Jun 2022 14:03:17 +0000
Message-ID: <177111.c1156516553@nixpkgs.nixlore.dev>
In-Reply-To: <177111@nixpkgs.nixlore.dev>
References: <177111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177111#issuecomment-1156516553
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build nixosTests.allDrivers.vscodium
@ofborg test vscodium.xorg
@ofborg test vscodium.wayland
@ofborg build vscodium
