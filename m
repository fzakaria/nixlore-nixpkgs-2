From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ounit2: 2.2.6 -> 2.2.7
Date: Tue, 28 Mar 2023 21:36:21 +0000
Message-ID: <222524.c1487625698@nixpkgs.nixlore.dev>
In-Reply-To: <222524@nixpkgs.nixlore.dev>
References: <222524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222524#issuecomment-1487625698
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see that in a lot of places we explicitly say `duneVersion = "3"`. I think it would be better to just remove these entirely and rely on the default value. If we ever bump duneVersion to 4, then we can always override packages where there is breakage. Otherwise, it is going to be a big pain to update all of these separately.

This PR is part of an attempt of advancing OCaml package ecosystem to reach dune version 3. After bump, default `duneVersion` may be removed. What stops removal is downstream breakage and some stabilization has to happen.

IMO, as the PR is large, would be best to focus on fixing actual Dune 3 downstream packages issues, avoiding matters that are specific to packages and unrelated to main goal.

[I'm trying to convey the general idea of not combining different matters and making something already large, massive.]
