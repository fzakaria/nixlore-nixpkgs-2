From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: etc
Date: Mon, 10 May 2021 15:41:08 +0000
Message-ID: <116690.c836856075@nixpkgs.nixlore.dev>
In-Reply-To: <116690@nixpkgs.nixlore.dev>
References: <116690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116690#issuecomment-836856075
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zimmi48
> * `origin` is not a very informative name. `version` sounded better, but I do understand the problem. Can we think of a better name?

That's the best name I could come with: `src` or any already used attribute name is excluded, and variations that are too close (like `source` for example) would be clumsy IMO. I'm open to suggestions though.

> * You also changed the version of non-release origins to `999` (instead of `dev`). Did you actually hit a problem because of the `dev` version?

Yes: it would be convenient that version comparison operations do satisfy `x.y.z < dev` (where `x`, `y` and `z` are numbers`. So I thought `999` both satisfied this condition and somehow intuitively mean "dev"...

> * `owner@repo:branch` is not very standard syntax. Is there an issue with the much more natural `owner/repo:branch`?

I cannot remember, I thought it could be ambiguous but I cannot remember the potential source of ambiguity...
