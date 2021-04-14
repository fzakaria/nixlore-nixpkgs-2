From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Two copies of dylibbundler
Date: Wed, 14 Apr 2021 22:35:38 +0000
Message-ID: <119385.c819893483@nixpkgs.nixlore.dev>
In-Reply-To: <119385@nixpkgs.nixlore.dev>
References: <119385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119385#issuecomment-819893483
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Happy to yield maintainership to @alexfmpe, but if we remove mine, idallly include the change that makes it propagate the dependency on otool (See #103163 and subsequent refinements.)

Mine's over two years old so might be best to just keep your implementation as it's basically a bump I think.

> We could also keep both of you as maintainers.

I have no problems with being co-maintainer or yielding it over. Have barely touched mac for a year.


> I think the only decision left then is whether to call it "dylibbundler" or "macdylibbundler", given that you didn't find the one that was called "dylibbundler", but someone searching for "dylibbundler" would find "macdylibbundler", maybe it makes sense to call it "macdylibbundler"? Maybe leave a package alias so "dylibbundler" will continue to work as a package name. I don't know if we try to avoid package aliases or not.

Makes sense to me
