From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.fakeNss: init
Date: Wed, 02 Dec 2020 11:49:04 +0000
Message-ID: <105685.r542755374@nixpkgs.nixlore.dev>
In-Reply-To: <105685@nixpkgs.nixlore.dev>
References: <105685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105685#pullrequestreview-542755374
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems overly specific for the NGINX use case. Why don't we just run the `shadowSetup` (slightly modified so the root dir can be set to `$out`) in a `runCommand` and use that as additional layer image? That would probably give a more general solution to this problem.
