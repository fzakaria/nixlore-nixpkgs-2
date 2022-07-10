From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cod: fix tests
Date: Sun, 10 Jul 2022 01:30:16 +0000
Message-ID: <167724.c1179634127@nixpkgs.nixlore.dev>
In-Reply-To: <167724@nixpkgs.nixlore.dev>
References: <167724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167724#issuecomment-1179634127
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice, when I proposed PR tests were green:
`--- PASS: TestLearnArgparseSubCommand`

Now it is failing:
`--- FAIL: TestLearnArgparseSubCommand`

Reviewers tested too. Question is WHY?

`TestLearnArgparseSubCommand` unit test could be skipped, but because of the sudden change it could be something else causing this.

I'm really wondering what is causing this regression.
