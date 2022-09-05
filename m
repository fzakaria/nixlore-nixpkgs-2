From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opencascade-occt_7-4 init version freeze at 7.4.0p1
Date: Mon, 05 Sep 2022 09:34:05 +0000
Message-ID: <189762.c1236764993@nixpkgs.nixlore.dev>
In-Reply-To: <189762@nixpkgs.nixlore.dev>
References: <189762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189762#issuecomment-1236764993
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This PR seeks to create a version freeze at 7.4 to help an effort into packaging topologic with nixpkgs.
> 
> Since the package is otherwise identically topologic should just use a local overwrite.

Thanks for the review!

I should probably have been more verbose about the reasoning.

I agree that it would be fine for topologic. My impression is that a lot of in-house solutions still relied on this version, and I thought packaging it separately would mean those users could use nix to install it. That would include using it for those things that are not packaged yet (including topologic which might not be easy to package).

As I understand it, a lot of the construction industry suffers immensely from a lack of reproducible builds and lack of technical know how, and I think nix can solve a lot of problems for them. So I was sort of hoping to use this as a little pilot example.

I dunno if that justifies making a separate version, and I'm perfectly fine with it not doing so in nixpkgs if it causes too many issues.
