From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Sat, 28 Oct 2023 20:11:27 +0000
Message-ID: <231951.c1783912152@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1783912152
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius latency on GNU config varies, so since we agree on which patch we want I think we should just add it to Nixpkgs in the meantime and proceed.
> 
> Plain `uefi` also solves the doubles problem: `meta.platforms` (which should probably be transitioned away from doubles but that's a another problem) can express this properly after all.

In that case, I will rebase on @amjoseph-nixpkgs PR for testing the triples for gnu-config, will wait for him to go into staging and when this is done, this PR will also have to go into staging because of the needed triples if that's fine.
