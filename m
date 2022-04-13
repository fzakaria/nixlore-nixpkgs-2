From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epiphany: 42.0 -> 42.1
Date: Wed, 13 Apr 2022 05:54:30 +0000
Message-ID: <168444.c1097587852@nixpkgs.nixlore.dev>
In-Reply-To: <168444@nixpkgs.nixlore.dev>
References: <168444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168444#issuecomment-1097587852
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, it was related to Pantheon.

This works on my system:

```
[davidak@gaming:~]$ cd /home/davidak/.cache/nixpkgs-review/pr-168444/nixpkgs

[davidak@gaming:~/.cache/nixpkgs-review/pr-168444/nixpkgs]$ nix-shell . -A pantheon.epiphany

[nix-shell:~/.cache/nixpkgs-review/pr-168444/nixpkgs]$ epiphany
```
