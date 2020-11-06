From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-20.09] shadow: 4.8 -> 4.8.1
Date: Fri, 06 Nov 2020 17:11:04 +0000
Message-ID: <102992.c723195098@nixpkgs.nixlore.dev>
In-Reply-To: <102992@nixpkgs.nixlore.dev>
References: <102992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102992#issuecomment-723195098
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is a mass rebuild, please target `staging-20.09`

```
git rebase --onto=origin/staging-20.09 HEAD^
git push .. .. --force
```
then change target branch
