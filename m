From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.52 -> 1.19.55
Date: Mon, 17 May 2021 17:09:00 +0000
Message-ID: <120066.c842490198@nixpkgs.nixlore.dev>
In-Reply-To: <120066@nixpkgs.nixlore.dev>
References: <120066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120066#issuecomment-842490198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry to be annoying, but this is no longer the most up-to-date version of awscli1, [1.19.72](https://github.com/aws/aws-cli/releases/tag/1.19.72) is, could that be the reason I'm getting this error trying to build it?:
```
ERROR: Could not find a version that satisfies the requirement colorama<0.4.4,>=0.2.5 (from awscli)
ERROR: No matching distribution found for colorama<0.4.4,>=0.2.5
```
We have version 0.4.4. Just substituteInPlace the version range.
