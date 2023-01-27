From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03 -> 20.09 regression: unable to deploy new (20.09) configuration due to initrd secrets of previous (20.03) configuration
Date: Fri, 27 Jan 2023 18:12:15 +0000
Message-ID: <101462.c1406904718@nixpkgs.nixlore.dev>
In-Reply-To: <101462@nixpkgs.nixlore.dev>
References: <101462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101462#issuecomment-1406904718
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that was fixed by [`eccc1e5` (#210812)](https://github.com/NixOS/nixpkgs/pull/210812/commits/eccc1e5bf482491187e914a4c37ba45a5de56703)? (Only in unstable yet but we may want to backport, cc @rnhmjoj)
