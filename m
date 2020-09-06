From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.copySystemConfiguration + flake = ThrownError
Date: Sun, 06 Sep 2020 09:08:01 +0000
Message-ID: <97252.c687733379@nixpkgs.nixlore.dev>
In-Reply-To: <97252@nixpkgs.nixlore.dev>
References: <97252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97252#issuecomment-687733379
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the configuration is taken via `nixos-rebuild switch --flake ~/myFlakeDir` so it doesnt  need to look into `<nixos-config>`. Couldn't it just copy the flake used instead ?
