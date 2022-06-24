From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-appservice-irc: wait for postgres to start
Date: Fri, 24 Jun 2022 08:19:24 +0000
Message-ID: <178838.c1165326653@nixpkgs.nixlore.dev>
In-Reply-To: <178838@nixpkgs.nixlore.dev>
References: <178838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178838#issuecomment-1165326653
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no guarantee that the postgresql database is local, right? An customizable option similar to `services.mautrix-telegram.serviceDependencies` would be more suitable in my opinion.
