From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9{6,8}: work around output cycles on aarch64-darwin
Date: Fri, 03 Nov 2023 13:33:03 +0000
Message-ID: <258280.c1792444513@nixpkgs.nixlore.dev>
In-Reply-To: <258280@nixpkgs.nixlore.dev>
References: <258280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258280#issuecomment-1792444513
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this issue here will still happen unless the PR is merged

Ah, so just so I understand, in order to fix the issue you're running into, both of the following things need to happen:

- GHC needs to be patched
- this PR needs to be merged

That is to say, if either GHC is patched without merging this PR, or this PR is merged without GHC being patched, it won't fix the issue, correct?
