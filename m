From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn nixos module can't reconnect or disconnect on failure
Date: Wed, 24 May 2023 10:22:55 +0000
Message-ID: <233662.c1560851707@nixpkgs.nixlore.dev>
In-Reply-To: <233662@nixpkgs.nixlore.dev>
References: <233662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233662#issuecomment-1560851707
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.
How about `--ping-restart n` option? From the description it seems that using this you can force a restart of the openvpn process, which should trigger up and down scripts dealing with resolv.conf
