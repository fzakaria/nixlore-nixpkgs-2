From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: fix runtime error on darwin
Date: Sat, 15 Apr 2023 22:30:01 +0000
Message-ID: <226334.c1509990335@nixpkgs.nixlore.dev>
In-Reply-To: <226334@nixpkgs.nixlore.dev>
References: <226334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226334#issuecomment-1509990335
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running Ladybird works fine. When going to `https://duckduckgo.com` [the app crashes](https://gist.github.com/yamashitax/d04deb0a53a7e91490b667a93101f4e6).

This is normal, `ladybird` also crashes on the site under Linux.

However, there seems to be a regression on `x86_64-darwin` [since February](https://hydra.nixos.org/job/nixpkgs/trunk/ladybird.x86_64-darwin), I will look into it.
