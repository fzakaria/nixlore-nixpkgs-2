From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: enable more features
Date: Tue, 21 Sep 2021 01:25:16 +0000
Message-ID: <138641.c923502008@nixpkgs.nixlore.dev>
In-Reply-To: <138641@nixpkgs.nixlore.dev>
References: <138641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138641#issuecomment-923502008
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, but to my understanding the base unbound is only used for bootstrapping systemd (since there's a dependency cycle between unbound with systemd enabled, gnutls and systemd). unbound-full is what people should use.
