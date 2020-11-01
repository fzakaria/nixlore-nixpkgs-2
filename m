From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: use upstream systemd service config.
Date: Sun, 01 Nov 2020 05:40:24 +0000
Message-ID: <102202.c720034206@nixpkgs.nixlore.dev>
In-Reply-To: <102202@nixpkgs.nixlore.dev>
References: <102202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102202#issuecomment-720034206
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Ready for another look. The package now includes the systemd unit (with correct paths and removed impure /etc reference), and the module is the minimum deviation from that to make the module parameter work. Tested successfully on my own NixOS systems.
