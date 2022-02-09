From: "grantbevis" <grantbevis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot see iptables masquerade rule set by systemd since 21.11
Date: Wed, 09 Feb 2022 12:10:41 +0000
Message-ID: <156041.c1033694510@nixpkgs.nixlore.dev>
In-Reply-To: <156041@nixpkgs.nixlore.dev>
References: <156041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156041#issuecomment-1033694510
X-GitHub-Login: grantbevis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This particular issue is also giving me issues running docker on NixOS 21.11 in WSL2 on Windows 10. It requires iptables and the docker service fails to start due to docker trying to issue iptables a command and the nftables reply throws docker as an error. Same configuration using systemd v247 via 21.05 works fine
