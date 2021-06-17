From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.pprint: 20171003 -> 20200410
Date: Thu, 17 Jun 2021 09:48:46 +0000
Message-ID: <125894.c863097831@nixpkgs.nixlore.dev>
In-Reply-To: <125894@nixpkgs.nixlore.dev>
References: <125894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125894#issuecomment-863097831
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What’s the purpose of this PR in the first place?

When I first started upgrading libraries. I didn't have the goal of updating Esy only. I was expecting to use Nix only (no Esy, no opam, no npm). As I understood the limitations of this approach I have pivoted to using Esy.

So if Esy doesn't have it as a dependency, other project had this as a dependency or a dependency of dependency. As of late I have prioritized Esy dependencies only. And refrained from new unnecessary package upgrades.

Esy is still failing to build. And syncing dependencies is a way of making it's porting easier. At least I will know it is not a version problem.

My decision on upstreaming each dependency in isolation was to gather feedback early and provide some value back to the community. But I could only realize the drawbacks of it as of late. Like I could not properly test things for lack of integration. `propagatedBuildInputs` being one. (I know you said to use `ocamlfind` but I'm missing something.)

Regarding this package, pprint, I understand it is breaking things and should be fixed. I could do it. Or we could ignore this for now. Either way, you can ignore it for now.
