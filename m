From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Sun, 26 Sep 2021 14:59:35 +0000
Message-ID: <139222.c927319561@nixpkgs.nixlore.dev>
In-Reply-To: <139222@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#issuecomment-927319561
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews everyone! I just pushed the suggestions.

> For the issue of duplicated large generated files, using upstream lock file is indeed the easiest way. But to remind, we can also use collect them and generate dependencies in a single run to a single file like what we did with nodePackages, which shares common dependencies.

That's a good point, would definitly be very useful to have. If possible, i would like to generate this automatically if `nugetDeps` is undefined. I'll look into this in the future, though for now I think this should be fine.
