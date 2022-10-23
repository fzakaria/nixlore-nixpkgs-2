From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.deepdiff: 5.8.2 -> 6.1.0
Date: Sun, 23 Oct 2022 16:58:36 +0000
Message-ID: <197338.c1288154378@nixpkgs.nixlore.dev>
In-Reply-To: <197338@nixpkgs.nixlore.dev>
References: <197338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197338#issuecomment-1288154378
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to break `sublime-music`:
```
ERROR: Could not find a version that satisfies the requirement deepdiff<6.0.0,>=5.0.2 (from sublime-music) (from versions: none)
ERROR: No matching distribution found for deepdiff<6.0.0,>=5.0.2
```
