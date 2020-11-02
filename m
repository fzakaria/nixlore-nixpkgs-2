From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Mon, 02 Nov 2020 18:52:34 +0000
Message-ID: <98299.c720659555@nixpkgs.nixlore.dev>
In-Reply-To: <98299@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#issuecomment-720659555
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we add a `enableHomed` flag, which still is set to `false` in our default `systemd` derivation?

That'd mean we won't ship untested features enabled by default, but people can get a systemd with homed, without rebuilding the world, by slightly overriding `systemd.package`.
