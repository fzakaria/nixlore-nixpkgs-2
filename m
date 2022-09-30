From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgtkflow: split into 3 separate derivations
Date: Fri, 30 Sep 2022 13:06:44 +0000
Message-ID: <193697.c1263552533@nixpkgs.nixlore.dev>
In-Reply-To: <193697@nixpkgs.nixlore.dev>
References: <193697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193697#issuecomment-1263552533
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i realize that this PR didn't trigger any automated testing

That’s due to the commit message not containing an attribute name. We do not really have a convention for commit messages when splitting packages but comma separated list of attribute names [should work](https://github.com/nixos/ofborg#automatic-building). Or you can trigger it manually with:

@ofborg build libgflow libgtkflow3 libgtkflow4
