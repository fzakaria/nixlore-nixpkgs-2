From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: etc
Date: Mon, 10 May 2021 15:34:38 +0000
Message-ID: <116690.c836847741@nixpkgs.nixlore.dev>
In-Reply-To: <116690@nixpkgs.nixlore.dev>
References: <116690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116690#issuecomment-836847741
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some comments:
- `origin` is not a very informative name. `version` sounded better, but I do understand the problem. Can we think of a better name?
- You also changed the version of non-release origins to `999` (instead of `dev`). Did you actually hit a problem because of the `dev` version?
- `owner@repo:branch` is not very standard syntax. Is there an issue with the much more natural `owner/repo:branch`?
