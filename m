From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-20.09] Add ghc8102BinaryMinimal to stay within hydra limits on aarch64
Date: Tue, 03 Nov 2020 09:49:51 +0000
Message-ID: <102504.c721012547@nixpkgs.nixlore.dev>
In-Reply-To: <102504@nixpkgs.nixlore.dev>
References: <102504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102504#issuecomment-721012547
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've
  - tested this PR locally and it can still bootstrap ghc despite removing the files that take it below the limit :tada: 
  - rebased it, cleaned up and has inline docs
  - `hydraPlatforms = []` when the docs are stripped, for legal reasons

Presumably hydra will still allow it to be built for use as a dependency.

Thanks @cole-h. I suppose ofborg was failing in the comparison step because the old version was bad, so it seems like ofborg should work now :tada:
