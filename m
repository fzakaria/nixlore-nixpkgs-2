From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixStatic: make relocatable
Date: Fri, 25 Feb 2022 16:01:32 +0000
Message-ID: <161812.c1050979646@nixpkgs.nixlore.dev>
In-Reply-To: <161812@nixpkgs.nixlore.dev>
References: <161812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161812#issuecomment-1050979646
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm happy to do it both ways.

Then it's better to do it upstream, because then we can start releasing the static binary as part of the Nix release process (so for instance people could download a single file `https://nixos.org/static-nix` pointing to the latest release).
