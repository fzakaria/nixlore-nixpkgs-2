From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09 backport] tor-browser-bundle-bin: mark as broken
Date: Wed, 04 Nov 2020 17:43:14 +0000
Message-ID: <102628.c721876984@nixpkgs.nixlore.dev>
In-Reply-To: <102628@nixpkgs.nixlore.dev>
References: <102628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102628#issuecomment-721876984
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, hope I did that right, since its a merge commit.

no, it should just be the commit itself
```
git cherry-pick -x 968348bd188315597c94e40b19442b45b2da4ec5
```

I found this by going to the original PR, going down to the "merge" comment from github, it has a commit hash listed of the merge commit. Click on it. It will show that it has two parents, click on either one to see if it's the correct commit, generally it's the second one in github.

you can also do use the `-m` but I generally choose the wrong parent with this, and it's annoying
