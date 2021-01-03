From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: fix hardware acceleration
Date: Sun, 03 Jan 2021 13:31:13 +0000
Message-ID: <108224.c753617586@nixpkgs.nixlore.dev>
In-Reply-To: <108224@nixpkgs.nixlore.dev>
References: <108224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108224#issuecomment-753617586
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose we stop providing our own `systemd` unit and start consuming the [upstream](https://github.com/jellyfin/jellyfin/blob/cb94b5a94460be58e1b90366ef0ee45b8de1c0d1/debian/jellyfin.service) unit instead. When someone wants to make changes to the unit they can submit a PR upstream and have the `jellyfin` developers review it. In **my** opinion NixOS shouldn't be making these types of decisions (excessive `systemd` hardening when we don't know how software will react to this) - we're just a distro.
