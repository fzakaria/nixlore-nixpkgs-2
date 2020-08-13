From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Thu, 13 Aug 2020 22:30:21 +0000
Message-ID: <95369.c673741956@nixpkgs.nixlore.dev>
In-Reply-To: <95369@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#issuecomment-673741956
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was very hard to track this with GHC86 so I just looked for the first version that supported GHC810 and was able to get it to work with some small mods.

There is a problem with infinite recursion when trying to override some packages like time, so I agree with @peti 's analysis that this recipe is brittle, but on the other hand, since it is an application and not a library I'd say it is okay to pin some of its dependencies.
