From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: foldingathome
Date: Thu, 03 Aug 2023 03:32:24 +0000
Message-ID: <246631.c1663241705@nixpkgs.nixlore.dev>
In-Reply-To: <246631@nixpkgs.nixlore.dev>
References: <246631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246631#issuecomment-1663241705
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this is related to #245894. Henceforth, all python2 builds will be broken. I am trying to pin nixpkgs before this commit, and I will report back how it goes.

I can confirm that pinning python2 to the parent https://github.com/NixOS/nixpkgs/commit/020ff5ccb510f0eb1810a42bfa0f8fcd68ba4822 of #245894 works for me. 

> hey, do you mind giving #246832 a try?

I am actually not using fahclient but another python2 package (`gimpPlugins.resynthesizer`), but the error message is identical so I didn't bother to open a new issue. Maybe @leungbk can check?
