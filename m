From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman: Add docker socket support
Date: Fri, 21 May 2021 12:47:51 +0000
Message-ID: <123841.c845926299@nixpkgs.nixlore.dev>
In-Reply-To: <123841@nixpkgs.nixlore.dev>
References: <123841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123841#issuecomment-845926299
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry but that isn't what I meant. Why can't this be handled by generic method via ghostunnel without the needing a podman.networksocket option?

It adds value. You don't have to look up the details of where the socket is, how the ghostunnel syntax works, etc. It provides a single open source solution for this small problem. It also makes the possibility of exposing Podman via TLS discoverable in the NixOS option docs.
