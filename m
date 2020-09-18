From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] agdaPackages.standard-library: 1.3 -> 1.4
Date: Fri, 18 Sep 2020 09:51:41 +0000
Message-ID: <98199.c694772514@nixpkgs.nixlore.dev>
In-Reply-To: <98199@nixpkgs.nixlore.dev>
References: <98199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98199#issuecomment-694772514
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer not to modify the test here, and likely not in this way. I don't think anything else checks that all their packages build.

But we should add some test somewhere that builds all packages, do you agree? Where could such a test reside?

> Don't update yet and wait for some things to catch up

I guess that's fine as well. As far as I could see, `generic` is the only package that failed, and it's probably fairly easy to fix.
 
> Add a standard-library_1.3 package

I think that's a great option as well. I can make the standard library builder generic and call it twice, with both versions.

I'd go for first waiting a bit until all packages work with 1.4. It's an interesting experiment to see whether there is enough motivation in the community to stay coherent. If it works out fine, then great. If not, we can wonder about the other options.
