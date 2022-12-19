From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hedgedoc: StateDirectory= path is absolute, ignoring
Date: Mon, 19 Dec 2022 20:35:51 +0000
Message-ID: <198250.c1358285845@nixpkgs.nixlore.dev>
In-Reply-To: <198250@nixpkgs.nixlore.dev>
References: <198250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198250#issuecomment-1358285845
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if the `StateDirectory` should be an array...
my current workaround:
`systemd.services.hedgedoc.serviceConfig.StateDirectory = lib.mkForce "/var/lib/hedgedoc";`
