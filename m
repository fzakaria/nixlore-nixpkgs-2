From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: use umask and chmod to protect configuration
Date: Wed, 05 May 2021 08:59:10 +0000
Message-ID: <121728.c832530267@nixpkgs.nixlore.dev>
In-Reply-To: <121728@nixpkgs.nixlore.dev>
References: <121728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121728#issuecomment-832530267
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unless we require that they are placed in /var/lib/matrix-dendrite

That's what I had done in a previous iteration of my PR where I had a systemd service generate the TLS keys
