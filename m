From: "GabTheBab" <GabTheBab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Windscribe
Date: Fri, 14 Jun 2024 07:22:13 +0000
Message-ID: <158368.c2167398239@nixpkgs.nixlore.dev>
In-Reply-To: <158368@nixpkgs.nixlore.dev>
References: <158368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158368#issuecomment-2167398239
X-GitHub-Login: GabTheBab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also seems to need to be able to read/write to /etc/windscribe/config.ovpn and /etc/windscribe/rules.{v4,v6}. So a flat patch to make it look in the nix store for these is not enough.
