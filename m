From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mark broken package broken
Date: Sun, 09 Apr 2023 19:08:35 +0000
Message-ID: <225441.c1501193884@nixpkgs.nixlore.dev>
In-Reply-To: <225441@nixpkgs.nixlore.dev>
References: <225441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225441#issuecomment-1501193884
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git checkout origin/master
$ git revert -m 1 c5b01a1
$ nix build .#python3Packages.pytorch
```
and it build.
