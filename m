From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg-server fails to start on 22.05: "no screens found"
Date: Sat, 24 Dec 2022 15:32:39 +0000
Message-ID: <177775.c1364545861@nixpkgs.nixlore.dev>
In-Reply-To: <177775@nixpkgs.nixlore.dev>
References: <177775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177775#issuecomment-1364545861
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue and passing `i915.force_probe=46a6` worked in my case. It still boots 5.15 (as I am also using ZFS).
I am not sure what stability/performance penalties I do have though. I think 5.15 is not aware of e/p cores yet.
