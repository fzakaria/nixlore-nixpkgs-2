From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonelib-gfx: 4.6.6 -> 4.7.0
Date: Wed, 20 Oct 2021 14:36:02 +0000
Message-ID: <142259.c947730646@nixpkgs.nixlore.dev>
In-Reply-To: <142259@nixpkgs.nixlore.dev>
References: <142259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142259#issuecomment-947730646
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope that you can recover your original PR with these commands:
```
git checkout cubocore-pkgs
git reset --hard dda1752
```
and then try to rebase it again:
```
git fetch origin
git rebase origin/master
```
