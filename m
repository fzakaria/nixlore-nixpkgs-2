From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] velero: 1.5.4 -> 1.6.0
Date: Thu, 15 Apr 2021 12:31:14 +0000
Message-ID: <119369.c820385416@nixpkgs.nixlore.dev>
In-Reply-To: <119369@nixpkgs.nixlore.dev>
References: <119369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119369#issuecomment-820385416
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure that's the right way to do it.
> Also, why do some packages in Go have this ? Is this related to inner working of the software or is there any other reason to do it?
> I'm a maintainer on some other Go packages, so if I missed anything it'd be nice to know.

As far as I know they are purely "cosmetics", I believe it serves for bug reports or something like a form of tracking, so you have not only the release but the commit that generated that binary, in a way it helps in reproducibility.

At least that's what I understood by seeing codes like Velero, Popeye, K9S and others.

I also do not know at the moment a way to deal with this automatically, in a way it is information that Nix has access to when it downloads a certain release, it is the last commit for that release.

It might not be worth it to bump into it.

@SuperSandro2000 do you know any way to access this type of information from Git during build?
