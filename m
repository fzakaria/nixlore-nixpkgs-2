From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for conda binary packages
Date: Wed, 19 May 2021 09:20:10 +0000
Message-ID: <123323.c843916292@nixpkgs.nixlore.dev>
In-Reply-To: <123323@nixpkgs.nixlore.dev>
References: <123323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123323#issuecomment-843916292
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note I don't want to dictate how things should be in Nixpkgs/Python. We're a community here, and you are contributing a lot to the ecosystem. I also have hardly time left for Nixpkgs. The thing is, everything we add can be used and then you end up "supporting" it. The question is what we want to support!

> In general I'm not a fan of shifting more work to the user. I also think that installing manylinux wheels is still too complicated.
I even would have proposed to create a format manylinux that has everything on board.

Yes, I understand your view. I still have a bit the hope that someday we would not need to have custom builders, and be able to do everything with hooks (although there are clear downsides to that as well.

As it is, this change is good to me. About adding the `format` change (also for manylinux), I suggest opening a different issue/PR. I am sure others would be interested in it.

> I'm happy to maintain the conda related hooks/packages. Is there any way I can add myself as a maintainer? Hooks don't have a meta field as far as I can tell.

Great. One option for things other than derivations is to use the `CODEOWNERS` file.
