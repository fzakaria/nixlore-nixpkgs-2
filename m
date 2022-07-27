From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana-agent: update example to merge with defaults
Date: Wed, 27 Jul 2022 09:16:39 +0000
Message-ID: <178298.c1196475548@nixpkgs.nixlore.dev>
In-Reply-To: <178298@nixpkgs.nixlore.dev>
References: <178298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178298#issuecomment-1196475548
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Summoning @roberth and @infinisil ;-)

A @roberth materializes and agrees with @zimbatm and @Mic92. He adds that the `mkDefault` should be applied to the individual values, because it's the _whole_ `mkDefault` argument that gets replaced.
