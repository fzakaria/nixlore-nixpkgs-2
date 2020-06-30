From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkd: cannot use the option DNSDefaultRoute=
Date: Tue, 30 Jun 2020 22:40:45 +0000
Message-ID: <91761.c652083515@nixpkgs.nixlore.dev>
In-Reply-To: <91761@nixpkgs.nixlore.dev>
References: <91761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91761#issuecomment-652083515
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I leave the possibility to use the old PrefixRoute= option so that NixOS users can use the module with an older systemd version? If yes, what is the oldest version of systemd that we should support?

IMHO we should only support the options that the `systemd` package of the *same* nixpkgs checkout supports.
