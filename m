From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc865Binary: disable stripping once again on ARMv8
Date: Tue, 22 Sep 2020 02:16:32 +0000
Message-ID: <98265.c696474808@nixpkgs.nixlore.dev>
In-Reply-To: <98265@nixpkgs.nixlore.dev>
References: <98265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98265#issuecomment-696474808
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we could try to push it and see, but IIRC the stripping was done due to us hitting Hydra's output size limit (was it 2 GiB for sum of output NAR sizes

Oh yeah, good memory.  This does sound familiar.  I think you're right here.  This appears to be the issue where it was discussed:

https://github.com/NixOS/nixpkgs/issues/66277
