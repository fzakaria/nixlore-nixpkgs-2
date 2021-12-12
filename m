From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cryptography: 3.4.2 -> 36.0.0
Date: Sun, 12 Dec 2021 19:05:09 +0000
Message-ID: <150320.c991952824@nixpkgs.nixlore.dev>
In-Reply-To: <150320@nixpkgs.nixlore.dev>
References: <150320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150320#issuecomment-991952824
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sslyze` needs some requirements hacking:
```
ERROR: Could not find a version that satisfies the requirement cryptography<4.0,>=2.6 (from sslyze) (from versions: none)
ERROR: No matching distribution found for cryptography<4.0,>=2.6
```
