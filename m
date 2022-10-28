From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vdirsyncer: fix description
Date: Fri, 28 Oct 2022 16:45:44 +0000
Message-ID: <198247.c1295224716@nixpkgs.nixlore.dev>
In-Reply-To: <198247@nixpkgs.nixlore.dev>
References: <198247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198247#issuecomment-1295224716
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense.

Since the entire pipeline (from Nix to HTML) is untyped, it's not surprising that we fail to catch type errors. XSLT certainly won't help with that. It's a sad state of affairs.

I guess this check would belong in `mergeJSON.py`.
