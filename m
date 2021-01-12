From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Tue, 12 Jan 2021 12:22:19 +0000
Message-ID: <101864.c758621363@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-758621363
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domust you can replace both the `systemd` `service` and `socket` declaration with `systemd.packages = [ pkgs.nordvpn ];` because the package already ships these files :+1: Just make sure you patch any incorrect absolute paths in the `nordvpn` derivation.
