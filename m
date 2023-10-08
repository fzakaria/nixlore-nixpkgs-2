From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman cannot be downloaded from nixpkgs.
Date: Sun, 08 Oct 2023 05:06:42 +0000
Message-ID: <259147.c1751922368@nixpkgs.nixlore.dev>
In-Reply-To: <259147@nixpkgs.nixlore.dev>
References: <259147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259147#issuecomment-1751922368
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for showing up late, everyone. I see a few options. It'd be nice to get some votes/opinions below so any future passersby can understand why things changed the way that they did:

1) We do our best to maintain the `nixpkgs` version against the tip of `postman`.
2) We maintain a 3rd-party archive/mirror of `postman` tarballs (not super secure and also it would likely need to be the primary URL not the fallback URL since I think `fetchTree` and cousins still don't support fallback URLs.)
3) We remove `postman` from `nixpkgs`. This one makes me a bit sad since I'd like `nixpkgs` to support as many tools as possible, but this software _is_ non-free and there are decent alternatives to it. So, maybe it'd be good to pull support unless  `postman.com` makes a bunch of changes that makes it easier/more attractive to work with them.
