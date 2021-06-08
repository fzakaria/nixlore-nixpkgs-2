From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-slugify: 4.0.1 -> 5.0.2
Date: Tue, 08 Jun 2021 21:12:36 +0000
Message-ID: <126255.c857154535@nixpkgs.nixlore.dev>
In-Reply-To: <126255@nixpkgs.nixlore.dev>
References: <126255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126255#issuecomment-857154535
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` reports no new failures on macos 10.15.

On nixos x86_64, `homeassistant` fails with:

```
ERROR: Could not find a version that satisfies the requirement python-slugify==4.0.1 (from homeassistant)
ERROR: No matching distribution found for python-slugify==4.0.1
```
