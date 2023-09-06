From: "kip93" <kip93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsNative: init
Date: Wed, 06 Sep 2023 14:31:09 +0000
Message-ID: <253261.c1708488533@nixpkgs.nixlore.dev>
In-Reply-To: <253261@nixpkgs.nixlore.dev>
References: <253261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253261#issuecomment-1708488533
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I think it makes sense if we look at it as an extension of the build/host/target matrix, since this is allowing to get host native binaries; or it can be seen as just complementing `pkgsCross`, by allowing to go one step further.

But if we don't want to go this way, maybe somehow making the `nixpkgsFun` available so that one does not need to hack around things or need to import nixpkgs multiple times manually could be another solution (though `nixpkgsFun` does feel like a hack on its own, and can be problematic if one does not use it properly).
