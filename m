From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: fix build on darwin
Date: Sun, 21 Jun 2020 01:37:59 +0000
Message-ID: <91198.r434463593@nixpkgs.nixlore.dev>
In-Reply-To: <91198@nixpkgs.nixlore.dev>
References: <91198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91198#pullrequestreview-434463593
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

A much more elegant solution than `sed`ing -- thanks! I had never really looked at the Makefile, so I guess it makes sense that this is relatively easy.

borg is happy, so I'm happy (assuming this works as expected on darwin).

```
[2 built, 76 copied (1050.6 MiB), 298.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/91198
1 package built:
alacritty
```

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
