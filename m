From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-appservice-irc: wait for postgres to start
Date: Fri, 24 Jun 2022 09:06:13 +0000
Message-ID: <178838.c1165367136@nixpkgs.nixlore.dev>
In-Reply-To: <178838@nixpkgs.nixlore.dev>
References: <178838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178838#issuecomment-1165367136
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting after a service that does not exist locally is not a problem at all. It will not delay the service startup at all.
