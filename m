From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy.sh: use dynamic user + add defaults
Date: Mon, 29 May 2023 18:49:40 +0000
Message-ID: <234811.c1567422789@nixpkgs.nixlore.dev>
In-Reply-To: <234811@nixpkgs.nixlore.dev>
References: <234811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234811#issuecomment-1567422789
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I would have liked to not have to define the user at all, but I don't think there is a way to not define the user and provide a smooth migration process.

I've hardcoded the user and group since I can't think of a use case for running this service as another user. What do you both think ? 
It's less flexible, but it reduces cognitive load since you have less options to choose from. I'm not married to this decision, but I thought I would propose it.
