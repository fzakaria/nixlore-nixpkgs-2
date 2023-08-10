From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: stop using types.string
Date: Thu, 10 Aug 2023 04:24:45 +0000
Message-ID: <247937.c1672533850@nixpkgs.nixlore.dev>
In-Reply-To: <247937@nixpkgs.nixlore.dev>
References: <247937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247937#issuecomment-1672533850
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh darn, I figured out what went wrong. I thought I implemented nested type deprecation (https://github.com/NixOS/nixpkgs/pull/99132), but it turns out it had to be reverted (https://github.com/NixOS/nixpkgs/pull/121816), which I didn't remember.
