From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn: path now requires conversion to a string
Date: Fri, 11 Sep 2020 08:43:19 +0000
Message-ID: <97438.c690960897@nixpkgs.nixlore.dev>
In-Reply-To: <97438@nixpkgs.nixlore.dev>
References: <97438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97438#issuecomment-690960897
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a nixpkgs convention, enforced by the standard `fixupPhase`, to move binaries from /sbin to /bin and I can't see a single usage of `dontMoveSbin` in nixpkgs tree. Do you have an example when your patch would be necessary (not that adding /sbin would hurt AFAICT)?
