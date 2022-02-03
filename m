From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd-confinement: Fix with services using restrictive UMasks
Date: Thu, 03 Feb 2022 00:50:19 +0000
Message-ID: <147639.c1028498093@nixpkgs.nixlore.dev>
In-Reply-To: <147639@nixpkgs.nixlore.dev>
References: <147639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147639#issuecomment-1028498093
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it depends a bit on what we want for 21.11 -- for that branch we'd want 249.8 and not 250 if we want the fixes there?
> I'm using nixos-unstable myself and worked around the problem for now so am not in a particular hurry (I'm still rebuilding systemd locally for #147354 though... probably would have been worth updating with 249.8 last month but I forgot about it :| closing now), I don't have an opinion so leaving it to you.

21.11 should not be receiving the 250 bump. So 249.8 makes sense for stable.
