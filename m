From: "zuzuleinen" <zuzuleinen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bob: init at 0.5.3
Date: Wed, 07 Sep 2022 18:05:30 +0000
Message-ID: <189968.c1239713397@nixpkgs.nixlore.dev>
In-Reply-To: <189968@nixpkgs.nixlore.dev>
References: <189968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189968#issuecomment-1239713397
X-GitHub-Login: zuzuleinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No problem with that. You can always clean up everything locally and force push to this PR's branch with the correct final commits.

I hope I fixed now:

```shell
git reset --hard HEAD~2
```

and then I merged master again in my branch again with applying the correct formatting when fixing the conflict. So now there are only 3 commits with merge included. I guess I have to keep the merge to have the conflict fixed.
