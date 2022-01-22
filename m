From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: fix networking.networkd.static test
Date: Sat, 22 Jan 2022 01:04:43 +0000
Message-ID: <156083.c1019000309@nixpkgs.nixlore.dev>
In-Reply-To: <156083@nixpkgs.nixlore.dev>
References: <156083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156083#issuecomment-1019000309
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not 100% sure this is the perfect solution, but the scripted setup sets default gateways even harder and other link types also set their search domains with higher priority than standard option definitions. might be better to give `genericNetwork` an override argument for *just* the routes, but that's a larger problem.
