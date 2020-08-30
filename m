From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tunefish: init at unstable 2020-08-13
Date: Sun, 30 Aug 2020 15:52:09 +0000
Message-ID: <96539.c683436869@nixpkgs.nixlore.dev>
In-Reply-To: <96539@nixpkgs.nixlore.dev>
References: <96539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96539#issuecomment-683436869
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case a PR requires you to build more than it changes you can test it on top of your current system, with something like this in the checkout of the PR:
```
$ cat /run/current-system/nixos-version
20.09.git.48ef8562f2a
$ git rebase --onto 48ef8562f2a HEAD^ HEAD
```
