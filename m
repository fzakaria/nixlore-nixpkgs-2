From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Wed, 13 Mar 2024 20:25:46 +0000
Message-ID: <188086.c1995682206@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-1995682206
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main advantage of your patch is that you can install extensions globally and without home-manager. I guess chromium upstream will reject the patch, but maybe the ungoogled project could be convinced? Although I could understand if they don't want to maintain yet another patch.

The patch is simple enough to be maintained by nixpkgs or ungoogled-chromium (*with my ungoogled-chromium maintainer hat on* I'm not sure it fits the project goals though).

I don't really see the advantage of having support for extension management in the nixos module though, I think this belong in home-manager and home-manager only. We can still package extensions here for it of course, similar to how chromium hunspell dictionaries are already.
