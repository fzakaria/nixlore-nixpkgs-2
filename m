From: "zarthross" <zarthross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.4.2 -> 2.5.0
Date: Sat, 10 Sep 2022 12:53:40 +0000
Message-ID: <190138.c1242722911@nixpkgs.nixlore.dev>
In-Reply-To: <190138@nixpkgs.nixlore.dev>
References: <190138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190138#issuecomment-1242722911
X-GitHub-Login: zarthross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since I think a lot of people are waiting for this, here's a slightly hacky drop-in section for getting prusa-slicer 2.5.0 right now.

Here's a less hacky,  but more flakey approach to running right now:

```
nix run github:newAM/nixpkgs/prusa-slicer-2.5.0#prusa-slicer
```
