From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: pin electron 13
Date: Tue, 07 Sep 2021 15:41:17 +0000
Message-ID: <136995.r748133533@nixpkgs.nixlore.dev>
In-Reply-To: <136995@nixpkgs.nixlore.dev>
References: <136995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136995#pullrequestreview-748133533
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Let's keep `${electron}` on line 47 and just add one extra line after `let` on line 4.
This extra line will be

```
  electron = electron_13;
```

This is just a cosmetic change, but keeps the versions more closely together (on lines 1 and 4).

We use the same trick in https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/etcher/default.nix for example
