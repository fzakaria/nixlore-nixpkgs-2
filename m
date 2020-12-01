From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] autoPatchelfHook: optimize performance; better error handling
Date: Tue, 01 Dec 2020 18:41:52 +0000
Message-ID: <101142.c736743655@nixpkgs.nixlore.dev>
In-Reply-To: <101142@nixpkgs.nixlore.dev>
References: <101142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101142#issuecomment-736743655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, wouldn't it be best to include shellcheck as a github check, since multiple people are referring to it?

I would be definitely for it. Less work for me and the CI complains about a lot of stuff.

You could create an issue or if it is not to much work create a PR, too. It is important that only changed files are complained about.

> Would that change we welcomed, or is introducing python as a depdendency a deal breaker?

I would prefer it if it would be kept bash only to reduce rebuilds and cyclic dependencies. Maybe you can utilize parallels or some bash multi thread tricks like storing pids and waiting until they are done. I can dig you up an examplke if you like.
