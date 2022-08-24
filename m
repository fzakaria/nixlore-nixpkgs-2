From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] w3m: 0.5.3+git20190105 -> 0.5.3+git20220429
Date: Wed, 24 Aug 2022 22:24:26 +0000
Message-ID: <188227.c1226509597@nixpkgs.nixlore.dev>
In-Reply-To: <188227@nixpkgs.nixlore.dev>
References: <188227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188227#issuecomment-1226509597
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some other things which should be cleaned up:
> 
> * `? null` in the inputs is not required when enabling features with booleans.
> * `with lib` should be removed and functions from lib should be prefixed with `lib.`.

@SuperSandro2000 Hello,

Thanks for the review.

I removed the `? null` from the inputs, the global `with lib` at the top of the file, then prefixed functions using lib with `lib.`.
