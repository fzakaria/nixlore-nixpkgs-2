From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: Use API to merge / override configurations
Date: Sun, 23 Jul 2023 13:05:18 +0000
Message-ID: <230196.c1646836095@nixpkgs.nixlore.dev>
In-Reply-To: <230196@nixpkgs.nixlore.dev>
References: <230196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230196#issuecomment-1646836095
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm a bit unhappy that we are no longer atomic if we do multiple curl requests
> 
> Why is a single, atomic curl request better? If there's a single, minor problem with it, it completely fails, and it's hard to debug why. This is exactly what happened in #230146, and what took me hours to debug.

Ah indeed. then we had no atomic behavior before also. So it's not a regression but an improvement
