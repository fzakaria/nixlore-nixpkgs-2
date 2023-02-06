From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss-bin: init at 3.2.4
Date: Mon, 06 Feb 2023 11:31:59 +0000
Message-ID: <214869.c1418937072@nixpkgs.nixlore.dev>
In-Reply-To: <214869@nixpkgs.nixlore.dev>
References: <214869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214869#issuecomment-1418937072
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like a viable alternative to `nodePackages.tailwind-css`, although that package is a bit more customizable, and is a bit smaller if you're already using something from `nodePackages`.
> 
> Maybe this should be `tailwindcss-bin` to hint that this isn't just an alias for the other?

Good point. I renamed it. I think the node version doesn't come with some plugins preinstalled that the tailwind team considers standard, while the binary version has them.
