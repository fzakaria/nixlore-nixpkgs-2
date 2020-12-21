From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] herbstluftwm 0.8.3 -> 0.9.1 + add tests
Date: Mon, 21 Dec 2020 15:12:47 +0000
Message-ID: <104920.c749023146@nixpkgs.nixlore.dev>
In-Reply-To: <104920@nixpkgs.nixlore.dev>
References: <104920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104920#issuecomment-749023146
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also please squash all herbstluftwm init related commits together.

What are "herbstluftwm init" commits? This is not an "init package" PR, herbstluftwm was already packaged.
Each commit corresponds to 1 and only 1 thing:
1. add maintainer
2. add maintainership to the package
3. update the package
4. enable the package's test
5. add a NixOS test for the module using the package.

I'd rather prefer to not merge (3) and (4) (or even (5)), the distinction between the two can be useful when bisecting/cherry-picking/retrieving patchs/etc. But I will if you prefer.
