From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.05] onionshare: 2.3.1 -> 2.4
Date: Wed, 06 Oct 2021 07:57:57 +0000
Message-ID: <140661.c935693453@nixpkgs.nixlore.dev>
In-Reply-To: <140661@nixpkgs.nixlore.dev>
References: <140661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140661#issuecomment-935693453
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow I convinced myself that it was working on master. Anyway fixing it in #140730

As far as 21.05 is concerned, it needs to use tor 0.4.6+ for stealth onion addresses to work, even with the right stem.

```
Client authentication support for v3 onions was added to ADD_ONION in tor version 0.4.6.1-alpha
```
