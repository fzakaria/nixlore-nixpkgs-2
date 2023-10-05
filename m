From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemd-networkd-wait-online` with `networking.useNetworkd` broken as of systemd 253.6
Date: Thu, 05 Oct 2023 00:43:33 +0000
Message-ID: <247608.c1747856132@nixpkgs.nixlore.dev>
In-Reply-To: <247608@nixpkgs.nixlore.dev>
References: <247608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247608#issuecomment-1747856132
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this with `systemd.network.enable` _without_ `networking.useNetworkd`. I had no interfaces configured with networkd. While this isn't a particularly useful configuration, :slightly_smiling_face: it shouldn't cause system activation to hang.
