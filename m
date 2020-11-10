From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add {pkgsMusl,pkgsStatic}.stdenv to build on hydra
Date: Tue, 10 Nov 2020 08:10:54 +0000
Message-ID: <89425.c724537269@nixpkgs.nixlore.dev>
In-Reply-To: <89425@nixpkgs.nixlore.dev>
References: <89425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89425#issuecomment-724537269
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's really saddening when fixing some things in pkgsStatic to run across old commits fixing packages which have since become broken.

If blocking channels isn't an option, is there some middle ground to stop this package set bitrotting again and again? Perhaps when packages become broken at least some record could be made of the commit which changed things?
