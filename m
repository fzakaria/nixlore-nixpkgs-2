From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RNDC does not work for bind+dhcpd setups on NixOS 22.05
Date: Wed, 01 Jun 2022 03:32:25 +0000
Message-ID: <175624.c1143079146@nixpkgs.nixlore.dev>
In-Reply-To: <175624@nixpkgs.nixlore.dev>
References: <175624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175624#issuecomment-1143079146
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense. But it would be nice to fix at the module level. I'm not too familiar with all of systemd's unit options, but BindReadOnlyPaths or readOnlyPaths seem like they might work.
