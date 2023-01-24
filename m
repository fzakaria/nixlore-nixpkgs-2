From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.0.231 -> 0.0.233
Date: Tue, 24 Jan 2023 20:11:41 +0000
Message-ID: <212444.r1268222894@nixpkgs.nixlore.dev>
In-Reply-To: <212444@nixpkgs.nixlore.dev>
References: <212444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212444#pullrequestreview-1268222894
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Runs as expected
```
[nix-shell:~/.cache/nixpkgs-review/pr-212444]$ ruff ~/git/kaldi-active-grammar/setup.py
/home/ckie/git/kaldi-active-grammar/setup.py:10:1: E401 Multiple imports on one line
/home/ckie/git/kaldi-active-grammar/setup.py:19:5: E401 Multiple imports on one line
[…]
```

Reviewed-by: ckiee <ckiee@users.noreply.github.com>
