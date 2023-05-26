From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/syncthing: turn into RFC42 style settings
Date: Fri, 26 May 2023 15:59:56 +0000
Message-ID: <233386.c1564604862@nixpkgs.nixlore.dev>
In-Reply-To: <233386@nixpkgs.nixlore.dev>
References: <233386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233386#issuecomment-1564604862
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 

thats generally used quite often with freeformTypes, like in home-assistant, keycloak, bookstack. I don't see any upside moving folders and devices out of settings again, since the extraConfig gives the same functionality anyway and causes weird double configuration scenarios. I could rework it anyway but it seems like a bit of redundant work.
