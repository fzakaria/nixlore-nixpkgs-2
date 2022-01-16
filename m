From: "anttisoikkeli" <anttisoikkeli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roon-server: open TCP ports 9330-9332 in firewall
Date: Sun, 16 Jan 2022 19:08:02 +0000
Message-ID: <154180.c1013933886@nixpkgs.nixlore.dev>
In-Reply-To: <154180@nixpkgs.nixlore.dev>
References: <154180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154180#issuecomment-1013933886
X-GitHub-Login: anttisoikkeli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault sorry for the late reply. At least for me `$ sudo iptables -I INPUT 1 -p tcp --dport 9330:9332 -j ACCEPT` fixed the problem, but I haven't been able to fix it by changing the configuration. Will try again with reboot. There maybe something I don't know about how it all plays out (like, does NixOS edit iptables on reboot or something). Will get back during today if I get it working by just editing the config, without running manual iptables commands.
