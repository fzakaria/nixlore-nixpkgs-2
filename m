From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Documentation: nixpkgs manual: move Python reference to the top of Python chapter
Date: Thu, 10 Aug 2023 13:36:10 +0000
Message-ID: <247117.c1673240042@nixpkgs.nixlore.dev>
In-Reply-To: <247117@nixpkgs.nixlore.dev>
References: <247117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247117#issuecomment-1673240042
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[NixOS/nixpkgs#246234 ](https://github.com/NixOS/nixpkgs/issues/246234) presents the problem statement of where the Python section stands as a manual (hence, reference material).

In summary, I'm proposing changes to the subsection to make the docs easier  to navigate and consult. The framework  being used is [Diátaxis](https://diataxis.fr/) and its definition of [reference](https://diataxis.fr/reference/). This PR aims to emphasize the content that it's closest to "pure reference". In any case, the docs need further editing efforts (incoming in future PRs) to achieve such goal.

I found it to be least problematic to move this non-reference content to the FAQ at this point. The questions would draw more attention for people looking for recipes, advice and explanations (which is what most of their content refers to). After moving them to the FAQ, the headings had to change to fit in and draw this attention. 

The only other alternative I see for now (besides just keeping them under `Reference`), would be to move them with the same headings to the best fitting spot under `User Guide`.
