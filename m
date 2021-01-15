From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] usbguard: 0.7.8 -> 1.0.0
Date: Fri, 15 Jan 2021 09:49:21 +0000
Message-ID: <109296.c760789799@nixpkgs.nixlore.dev>
In-Reply-To: <109296@nixpkgs.nixlore.dev>
References: <109296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109296#issuecomment-760789799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > line 55:
> > ++ lib.optional libgcrypt
> > ++ lib.optional libsodium;
> > line 64:
> > ++ lib.optional "--with-crypto-library=gcrypt"
> > ++ lib.optional "--with-crypto-library=sodium";
> 
> Not sure what this means 😅

I can't write review comments on those lines but on a second look that won't work because we have no flag to enable something. It should be fine like this for now.
