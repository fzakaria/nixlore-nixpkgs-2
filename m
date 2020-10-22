From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sqlalchemy: 1.3.19 -> 1.3.20
Date: Thu, 22 Oct 2020 02:38:11 +0000
Message-ID: <101295.c714184025@nixpkgs.nixlore.dev>
In-Reply-To: <101295@nixpkgs.nixlore.dev>
References: <101295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101295#issuecomment-714184025
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if it was under 500, I would be fine with master as well. But yea, better just target staging

```
git rebase --onto=origin/staging HEAD^
git push ... ... --force
```
then you need to edit the target branch on this PR
