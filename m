From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Mon, 10 Aug 2020 23:10:18 +0000
Message-ID: <91930.c671634134@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-671634134
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no response at all

Nix [was cited as one of the inspirations](https://youtu.be/-yUiLCGegJs?t=431) behind Pkg.jl.  It is a shame to see julia's support in NixOS languish.

> I'm also dis-motivated to explore this aspect, since their build system is of plain makefiles, and they keep patches of dependencies from so long ago, without documenting whether they are needed / used or not...

It seems pretty clear to me that upstream is only interested in supporting the configuration obtained by cloning their repository and typing `make` on a stock Linux distribution.  I understand their perspective in many ways, as having julia and all of its packages "just work" requires a lot of care, and building with unsupported configurations is very likely to result in brokenness somewhere in the package ecosystem if not in julia itself.  Julia is a bit special in this regard because of its emphasis on performance and also its need to support interfaces to other languages/frameworks that often have weird requirements.  I have found that typically, there is very good reason for these patches, even though at times they may not be documented except in git and github history.  (Admittedly, I am less involved in upstream than I used to be.)
