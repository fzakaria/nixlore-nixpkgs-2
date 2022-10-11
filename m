From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yggdrasil: want/before systemd's network.target
Date: Tue, 11 Oct 2022 08:08:51 +0000
Message-ID: <183126.c1274272832@nixpkgs.nixlore.dev>
In-Reply-To: <183126@nixpkgs.nixlore.dev>
References: <183126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183126#issuecomment-1274272832
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excerpts from Naïm Camille Favier's message of July 27, 2022 4:33 pm:
> If the services isn't wanted by any units it won't start on boot...

This is true, I've restored `wantedBy`.
