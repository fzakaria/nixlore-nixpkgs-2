From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.48.0 -> 0.49.1
Date: Wed, 01 Feb 2023 00:56:03 +0000
Message-ID: <213681.c1411285005@nixpkgs.nixlore.dev>
In-Reply-To: <213681@nixpkgs.nixlore.dev>
References: <213681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213681#issuecomment-1411285005
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please migrate the frontend build to `buildNpmPackage`, which will simplify maintenance a lot.
> 
> Edit: Hold off for the moment, there seems to be a problem in the builder, that requires a fix. So if we're in a hurry we can also merge as is and migrate later.
> 
> Anyway, here was my approach to test it using `buildNpmPackage`: https://github.com/NixOS/nixpkgs/compare/master...mweinelt:nixpkgs:winter-is-coming?expand=1

I didn't know about buildNpmPackage. It looks a lot easier!
