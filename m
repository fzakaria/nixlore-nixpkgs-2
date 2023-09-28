From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Occasionally, buildNpmPackage fails to download node_modules
Date: Thu, 28 Sep 2023 10:22:14 +0000
Message-ID: <257805.c1738877463@nixpkgs.nixlore.dev>
In-Reply-To: <257805@nixpkgs.nixlore.dev>
References: <257805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257805#issuecomment-1738877463
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is likely the same issue as #256873, I just haven't had time to dig into it

> I believe it might be `npm`'s issue, rather than nix's, actually.

It happens before `npm` touches stuff, so it's definitely something in our tooling
