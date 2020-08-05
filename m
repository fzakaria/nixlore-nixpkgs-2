From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] GHC / Haskell packages, wasm cross compilation support
Date: Wed, 05 Aug 2020 15:42:47 +0000
Message-ID: <92168.c669268075@nixpkgs.nixlore.dev>
In-Reply-To: <92168@nixpkgs.nixlore.dev>
References: <92168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92168#issuecomment-669268075
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> @dfordivam Looks good! Could you just update the other GHCs like I mentioned in [#92168 (review)](https://github.com/NixOS/nixpkgs/pull/92168#pullrequestreview-442614430) ? Sorry I took so long to get back to your PRs.

@Ericson2314  I did not change the 8.6.5 as it has the `dontStrip` set to `true`, and my "fix" of the `STRIP_CMD` will effect it.
ref: https://github.com/NixOS/nixpkgs/pull/64371/files
