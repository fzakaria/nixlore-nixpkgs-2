From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: support machine protocol
Date: Fri, 25 Nov 2022 20:00:36 +0000
Message-ID: <191713.c1327847379@nixpkgs.nixlore.dev>
In-Reply-To: <191713@nixpkgs.nixlore.dev>
References: <191713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191713#issuecomment-1327847379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In fact that's breaking configs at runtime when using e.g. `hostName = "ssh-ng://builder";`

This a hack that just happened to work because of our string concatenation

> but given that it's not even documented

It is https://search.nixos.org/options?channel=22.11&show=nix.buildMachines.*.protocol&from=0&size=50&sort=relevance&type=packages&query=nix.buildMachines.*.protocol or at which documentation part are you looking at?
