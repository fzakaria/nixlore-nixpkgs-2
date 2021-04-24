From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot forward ports; iptables does not recognize `--to-destination` option
Date: Sat, 24 Apr 2021 13:38:33 +0000
Message-ID: <120069.c826094536@nixpkgs.nixlore.dev>
In-Reply-To: <120069@nixpkgs.nixlore.dev>
References: <120069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120069#issuecomment-826094536
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really a maintainer and just contributed a bug fix here so I know as much as you do.

Have you tried it on a non-hardened kernel config? Did this work before and broke recently?

Could you put the contents of the file returned by this command?
```
nix-instantiate --eval '<nixpkgs/nixos>' -A config.systemd.services.firewall.serviceConfig.ExecStart
```
