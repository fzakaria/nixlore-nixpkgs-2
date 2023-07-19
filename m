From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Wed, 19 Jul 2023 13:00:49 +0000
Message-ID: <218020.c1642041637@nixpkgs.nixlore.dev>
In-Reply-To: <218020@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#issuecomment-1642041637
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> huh?
> 
> Anyways sorry, this completely slipped from my radar, unfortunately the last round of changes happened right when I was moving to a new flat 🙃

There was no Re-request review button on right side.

> Generally it's probably reasonable to implement a VM test to make sure we have something that breaks (and reminds us to fix the config), especially in this case misconfigurations easily land in master unnoticed.

Add `configureNginx` parameter to test?:
