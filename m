From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 99.0.4844.84 -> 100.0.4896.60
Date: Fri, 01 Apr 2022 18:55:27 +0000
Message-ID: <166809.c1086227985@nixpkgs.nixlore.dev>
In-Reply-To: <166809@nixpkgs.nixlore.dev>
References: <166809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166809#issuecomment-1086227985
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@michaeladler for the future: Could you confirm that everything up to the build phase succeeds - just to be sure?~~ Edit: Nvm, I completely forgot that we can actually use CI for that (normally that's too slow but your PRs are already open for long enough when I review them). ~~I.e. that you see the following output:~~
```
configuring
Done. Made 16682 targets from 2789 files in 4366ms
building
ninja: Entering directory `out/Release'
```
~~Otherwise these PRs don't really help much (but of course they don't hurt either).~~
And if you run a full build locally you could also confirm that both the build and test succeed (relevant for backporting).

Also: Should we include you in the list of ungoogled-chromium maintainers?
