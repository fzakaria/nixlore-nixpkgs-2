From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: drop unused auto* dependencies
Date: Tue, 17 Jan 2023 14:42:40 +0000
Message-ID: <210118.c1385533461@nixpkgs.nixlore.dev>
In-Reply-To: <210118@nixpkgs.nixlore.dev>
References: <210118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210118#issuecomment-1385533461
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you apply local patches to libtool by chance?

That would be my idea as well, but no. I am not applying any patches.

I tried to bisect the commit that might have broke it, but I ended up with a working build after bisect even on nixos-unstable-small. There is something smelly in libtool build.
