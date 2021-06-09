From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [staging] boost: bump default version to 1.7x
Date: Wed, 09 Jun 2021 21:06:55 +0000
Message-ID: <120259.c858101521@nixpkgs.nixlore.dev>
In-Reply-To: <120259@nixpkgs.nixlore.dev>
References: <120259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120259#issuecomment-858101521
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep in mind that, after this PR is merged, or even with this PR, we should also remove all overrides of packages where:
```nix
boost = boost17x;
```
As of now I count 11 occurences in `all-packages.nix`.
