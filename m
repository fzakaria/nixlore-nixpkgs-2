From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Wed, 26 Jan 2022 12:10:26 +0000
Message-ID: <156663.c1022140613@nixpkgs.nixlore.dev>
In-Reply-To: <156663@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#issuecomment-1022140613
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should consider removing `nix-unstable`. People who want the bleeding edge are better off using the `nix/master` flake, since it's always up to date.

It still has url-literals in it which have been removed quite a while back.

Also we can't just drop nixUnstable and then force people into using a flakes which is especially painful if you have no prior knowledge about functional programming languages. Probably a lot of people have switched to nixUnstable to get fixes in or try out flakes when the release 2.5 took a long time.
