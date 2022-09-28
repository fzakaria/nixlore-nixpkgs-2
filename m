From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: "infinite recursion encountered" if config.checkMetaRecursively
Date: Wed, 28 Sep 2022 09:16:54 +0000
Message-ID: <193296.c1260623547@nixpkgs.nixlore.dev>
In-Reply-To: <193296@nixpkgs.nixlore.dev>
References: <193296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193296#issuecomment-1260623547
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you explicitly set that option to true in your configuration?

Yes I did - TBH I don't remember what exactly prompted it, but it *sounds* like a good idea at least ;)

> Could you please confirm that the commit before works fine?

Confirmed

> Also, can you please try to minimize the package set which causes this? I think this is an issue with the check-meta evaluation, and it only surfaces through transitive dependencies.

Will-do (hopefully tonight)
