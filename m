From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/minecraft-server: let server shutdown cleanly
Date: Wed, 20 Jul 2022 08:15:28 +0000
Message-ID: <182149.c1189969487@nixpkgs.nixlore.dev>
In-Reply-To: <182149@nixpkgs.nixlore.dev>
References: <182149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182149#issuecomment-1189969487
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a simple `systemctl stop` command to the end of the test, I dont think anything more complicated is needed and that test should catch any errors that the shutdown logic would have.
