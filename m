From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add exe attribute to packages
Date: Mon, 07 Feb 2022 13:20:08 +0000
Message-ID: <158461.c1031462215@nixpkgs.nixlore.dev>
In-Reply-To: <158461@nixpkgs.nixlore.dev>
References: <158461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158461#issuecomment-1031462215
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When mainProgram is set, we also know that there is a prominent single program, which is not something you can infer from pname. Hence, setting mainProgram improves our data quality, so that's a good thing.

Wouldn't there be a lot of duplication for not a lot of gain? Shouldn't we set `mainProgram = null` if there is no clear main program, but default it to pname otherwise? I think requiring 95% of packages to set this for marginal gain is not the way to go tbh
