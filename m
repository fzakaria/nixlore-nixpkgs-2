From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware/printers: stop cupsd when unneeded
Date: Thu, 01 Dec 2022 14:14:58 +0000
Message-ID: <203454.c1333832365@nixpkgs.nixlore.dev>
In-Reply-To: <203454@nixpkgs.nixlore.dev>
References: <203454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203454#issuecomment-1333832365
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good: do we have NixOS test for cupsd? It would be nice to introduce one to test this kind of things.

There is (un)fortunately. I've been banging my head against it trying to figure out why it breaks.
For some very mysterious reason the socket-activated server (but not the client) loses its printers after restarting the service.
