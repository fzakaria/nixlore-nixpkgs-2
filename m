From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: textadept: Merge packages?
Date: Tue, 07 Jun 2022 16:44:05 +0000
Message-ID: <175768.c1148916399@nixpkgs.nixlore.dev>
In-Reply-To: <175768@nixpkgs.nixlore.dev>
References: <175768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175768#issuecomment-1148916399
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ioplker. I am new to contributing around here as well so I'm figuring this out as I go along :)

I fixed the build for both Textadept versions in #174632 and #174999, and that was how I noticed this oddity with the package names.

With the package names, it generally makes the most sense to have `textadept` refer to the current latest version of the project (11.3 at the moment). If there's good reason to keep the old version around then maybe we want to go back and add a `textadept10` that is pinned to stay on v10.8, as per the conventions in [Versioning](https://github.com/NixOS/nixpkgs/blob/master/doc/contributing/coding-conventions.chapter.md#versioning-sec-versioning).

The wiki pages talking about incompatible plugins is over a year old, so I assumed that the plugins were mostly updated for v11 and that v10 was no longer used. But it seems that I may have been wrong.

You are more familiar with using this program than I am. If you think it's necessary to keep v10 around then I'll support it. With Nix, there are of course ways to keep using prior versions, but it seems like there may be a reason that users would choose to continue using that specific version.
