From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [invalid] Update default gcc from 10 to 11
Date: Sun, 31 Oct 2021 11:59:46 +0000
Message-ID: <143950.c955686330@nixpkgs.nixlore.dev>
In-Reply-To: <143950@nixpkgs.nixlore.dev>
References: <143950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143950#issuecomment-955686330
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh while I appreciate the effort, I think that flooding the issue tracker with these kinds of issues is rather counter-productive.

In the past, we usually created a Hydra jobset and a branch (ahead of staging-next), did `Compare to staging-next` inside a jobset-eval and fixed all packages that are broken on the feature-branch, but not on staging-next. After a rebase against staging, it can be merged into staging.

Unless someone else wants to do it, I was planning to look into it as soon as I'm done with #133431.
