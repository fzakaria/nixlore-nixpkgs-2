From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-20.09] shadow: 4.8 -> 4.8.1
Date: Fri, 06 Nov 2020 19:48:39 +0000
Message-ID: <102992.c723267819@nixpkgs.nixlore.dev>
In-Reply-To: <102992@nixpkgs.nixlore.dev>
References: <102992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102992#issuecomment-723267819
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, you cloned from your fork:
```
git rebase --onto=upstream/staging-20.09 HEAD^
git push .. .. --force
```
should work
