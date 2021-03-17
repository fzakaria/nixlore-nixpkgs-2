From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.lxml: fix build on darwin
Date: Wed, 17 Mar 2021 22:01:52 +0000
Message-ID: <116669.c801471444@nixpkgs.nixlore.dev>
In-Reply-To: <116669@nixpkgs.nixlore.dev>
References: <116669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116669#issuecomment-801471444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this needs to be rebased on `staging-next` (i.e. some previous commits removed) and retargeted against `staging-next`.

```
git rebase --onto=staging --onto=staging-next --onto=master HEAD~1
```
