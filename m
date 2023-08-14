From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy change: pushing to protected branches is now blocked
Date: Mon, 14 Aug 2023 17:32:08 +0000
Message-ID: <249117.c1677778901@nixpkgs.nixlore.dev>
In-Reply-To: <249117@nixpkgs.nixlore.dev>
References: <249117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249117#issuecomment-1677778901
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I'm pretty sure that setting is not enabled. Indeed as an example, https://github.com/NixOS/nixpkgs/pull/249150 was merged 1 hour ago (when the setting was already in effect), and it was merged without any reviews.

The good thing is that dismissing reviews does allow merging again, even if it's your own PR. And even better: To dismiss reviews you have to give a reason, I tested this here: https://github.com/infinisil/github-test/pull/2#pullrequestreview-1577305009
