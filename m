From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add module for maddy
Date: Tue, 07 Dec 2021 17:41:06 +0000
Message-ID: <137260.c988137523@nixpkgs.nixlore.dev>
In-Reply-To: <137260@nixpkgs.nixlore.dev>
References: <137260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137260#issuecomment-988137523
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay sorry got it. This one worked:
```
git fetch origin master
git fetch onny maddy
git checkout maddy
git rebase master
git merge onny/maddy -X theirs
```
