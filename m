From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: check interface state files exist before acting on them
Date: Tue, 02 Jun 2020 06:30:23 +0000
Message-ID: <89159.c637308039@nixpkgs.nixlore.dev>
In-Reply-To: <89159@nixpkgs.nixlore.dev>
References: <89159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89159#issuecomment-637308039
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIUC this should happen when static routes are configured but no static addresses are given or vice versa. Can you confirm?

I can only confirm the case I have mentioned in the issue #89158: I have configured a `bond0` bond with `ens33` and `ens34` interfaces. I configured static IPs for `networking.interfaces.bond0` and I don't configure anything for `networking.interfaces.ens33` or `networking.interfaces.ens34`.
