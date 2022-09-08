From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflare-warp: init
Date: Thu, 08 Sep 2022 03:50:13 +0000
Message-ID: <168092.c1240184137@nixpkgs.nixlore.dev>
In-Reply-To: <168092@nixpkgs.nixlore.dev>
References: <168092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168092#issuecomment-1240184137
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WolfangAukang I tested it, it doesn't seem to work. Sorry for leading you to wrong path.

Looking into cloudflare forum, it seems to be the similar case for other Distros: https://community.cloudflare.com/t/disable-warp-svc-debug-logs/382246

I think we should just undo this commit and get this PR merged as this is usable in the current state and is on par with what's available in other distributions.
