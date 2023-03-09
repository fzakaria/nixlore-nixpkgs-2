From: "duckpuppy" <duckpuppy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `chromium-110.0.5481.177` is not supported on `x86_64-darwin`
Date: Thu, 09 Mar 2023 01:39:02 +0000
Message-ID: <220169.c1461138375@nixpkgs.nixlore.dev>
In-Reply-To: <220169@nixpkgs.nixlore.dev>
References: <220169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220169#issuecomment-1461138375
X-GitHub-Login: duckpuppy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Posting my config would be hard - it's fairly large.

However - I CAN narrow down a bit, but I'm trying to bisect to find the problem. I can use the unstable channel at 8c619a1f3cedd16ea172146e30645e703d21bfc1 without issue. So... something between then and today is the problem. I just have to narrow it down to a commit, which will be tough. I use home-manager, and it's up to date as of today. I can apply my config when using nixpkgs at the hash I posted above, if I update nixpkgs-unstable I get the error when running `home-manager switch`.
