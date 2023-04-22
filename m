From: "soloturn" <soloturn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: (Pop!_OS) COSMIC Epoch Desktop Environment
Date: Sat, 22 Apr 2023 05:58:25 +0000
Message-ID: <199563.c1518524626@nixpkgs.nixlore.dev>
In-Reply-To: <199563@nixpkgs.nixlore.dev>
References: <199563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199563#issuecomment-1518524626
X-GitHub-Login: soloturn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wsx-udscbt would you mind putting nix files in nix repositories, instead of upstream? there are one million linux flavours, and putting the files in upstream repositories is a maintenance nightmare. one example: cosmic epoch does not require meson any more. the nix files still refer to meson as nobody knows how to deal with nix files, and you as well have no time to maintain them.
