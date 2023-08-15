From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Documentation: nixpkgs manual: move Python reference to the top of Python chapter
Date: Tue, 15 Aug 2023 13:32:28 +0000
Message-ID: <247117.c1678941382@nixpkgs.nixlore.dev>
In-Reply-To: <247117@nixpkgs.nixlore.dev>
References: <247117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247117#issuecomment-1678941382
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In summary, I'm proposing changes to the subsection to make the docs easier to navigate and consult. The framework being used is [Diátaxis](https://diataxis.fr/) and its definition of [reference](https://diataxis.fr/reference/). This PR aims to emphasize the content that it's closest to "pure reference". In any case, the docs need further editing efforts (incoming in future PRs) to achieve such goal.

I'm all for following the framework, and keeping reference reference only.

> I found it to be least problematic to move this non-reference content to the FAQ at this point. The questions would draw more attention for people looking for recipes, advice and explanations (which is what most of their content refers to). After moving them to the FAQ, the headings had to change to fit in and draw this attention.

I get your point of moving parts to FAQ. I'd rather had the content was written in such a way that it would be part of the reference but that is more effort. And, writing reference material for Nixpkgs is extremely hard given we do not have any framework for say extracting docstrings (because you can't have those either).

Thus, I understand the changes, and I agree with the general direction and won't oppose it, however, I am afraid that more ends up in FAQ's which tend to be unorganized instead of structured reference material.
