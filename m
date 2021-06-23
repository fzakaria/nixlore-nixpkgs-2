From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: Enable BTF
Date: Wed, 23 Jun 2021 21:59:34 +0000
Message-ID: <127922.c867188745@nixpkgs.nixlore.dev>
In-Reply-To: <127922@nixpkgs.nixlore.dev>
References: <127922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127922#issuecomment-867188745
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How should I do that? Just change the target branch in github's ui?

I'm not sure that works. For me I do:
```
git fetch --all
git checkout $myBranch
git rebase -i origin/staging
git push --force
```

You may or may not fiddle with GH's UI as well, not sure.
