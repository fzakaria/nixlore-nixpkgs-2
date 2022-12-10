From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi: revert closing firewall port by default
Date: Sat, 10 Dec 2022 13:34:44 +0000
Message-ID: <205399.c1345266467@nixpkgs.nixlore.dev>
In-Reply-To: <205399@nixpkgs.nixlore.dev>
References: <205399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205399#issuecomment-1345266467
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in https://github.com/NixOS/nixpkgs/pull/204618

Discussion at https://discourse.nixos.org/t/global-knob-to-always-set-openfirewall-false/23702/2

I'm not sure we should revert this. I actually disabled this explicitly after being surprised by its default just like @rapenne-s.
