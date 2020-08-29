From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dot-http: init at 0.2.0
Date: Sat, 29 Aug 2020 12:36:28 +0000
Message-ID: <96537.c683284803@nixpkgs.nixlore.dev>
In-Reply-To: <96537@nixpkgs.nixlore.dev>
References: <96537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96537#issuecomment-683284803
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can I use this (new?) "commit suggestion" feature and then you squash the commits, of is it better if I mirror them locally and rebase?

It's best to mirror them locally, but you should be able to get best from both worlds. First use the commit suggestions in the GitHub interface, then something like:

```
$ git pull --rebase
$ git rebase -i master
# Mark everything but the first commit squash, save and quit
$ git log # Verify that the history looks ok
$ git push -f
```
