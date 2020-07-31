From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-ident: switch to python3 interpreter
Date: Fri, 31 Jul 2020 07:05:57 +0000
Message-ID: <92912.r458958715@nixpkgs.nixlore.dev>
In-Reply-To: <92912@nixpkgs.nixlore.dev>
References: <92912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92912#pullrequestreview-458958715
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff LGTM

just please squash the fix up commits

E.g.
```
git reset HEAD~4
git add pkgs/
git commit --amend --no-edit
git push .. .. --force
```
