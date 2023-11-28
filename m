From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [DRAFT] nocodb: init at 0.84.1
Date: Tue, 28 Nov 2023 15:57:43 +0000
Message-ID: <153749.c1830147610@nixpkgs.nixlore.dev>
In-Reply-To: <153749@nixpkgs.nixlore.dev>
References: <153749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153749#issuecomment-1830147610
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I managed to package it for myself by writing a [small wrapper application](https://github.com/l5r/nixcfg/tree/master/pkgs/nocodb)

To add to this conversation (and to keep this PR alive), @l5r's wrapper app is distributed as [nocodb/nocodb-seed](https://github.com/nocodb/nocodb-seed) and _briefly_ mentioned in [NocoDB's README](https://github.com/nocodb/nocodb#node-application). Not sure how up-to-date `nocodb/nocodb-seed` is kept in relation to `nocodb`, so it might be worth just packaging the "seed" app along the package definition (like @l5r did) since it would provide greater control over the versioning.
But, like @SuperSandro2000 mentioned, `nocodb` could probably be in `nodePackages` as well?
