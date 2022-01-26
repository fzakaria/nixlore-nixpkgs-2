From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Wed, 26 Jan 2022 10:07:47 +0000
Message-ID: <156663.c1022049288@nixpkgs.nixlore.dev>
In-Reply-To: <156663@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#issuecomment-1022049288
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should consider removing `nix-unstable`. People who want the bleeding edge are better off using the `nix/master` flake, since it's always up to date.
