From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pacman miss dependencies fakeroot
Date: Fri, 28 Jul 2023 07:24:14 +0000
Message-ID: <245839.c1655182441@nixpkgs.nixlore.dev>
In-Reply-To: <245839@nixpkgs.nixlore.dev>
References: <245839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245839#issuecomment-1655182441
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to miss more dependencies:

```
$ nix-shell -p pacman fakeroot
==> ERROR: The download program curl is not installed.
```
