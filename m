From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipp: 3.6.0 -> 3.6.1
Date: Fri, 11 Mar 2022 11:18:13 +0000
Message-ID: <163612.c1065019467@nixpkgs.nixlore.dev>
In-Reply-To: <163612@nixpkgs.nixlore.dev>
References: <163612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163612#issuecomment-1065019467
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be frank: If you had linked the release notes you might have spotted a breaking change in this release, that you should have also noticed while building this package on aarch64-darwin as you claimed.
> 
> https://github.com/SIPp/sipp/releases/tag/v3.6.1

Oh, shoot! I actually didn't read the release notes but naively used nix-update to update the pkg. Looking at it again I now see that it fails on aarch64-darwin too and that I misinterpreted the output of nix-update.

Thank you for taking the time to look into it and obviously for pointing that out.
I'll try to fix it and update the PR then or if you prefer closing it I'll open another one once I reach a working state.
