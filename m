From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Mon, 12 Dec 2022 00:14:42 +0000
Message-ID: <127902.c1345703029@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1345703029
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think you want `-add_rpath` actually. That's only for paths that use `@rpath/some/where.dylib`. I think you'll want to use `-change`.

@flurie This approach seems to make sense. Have you had a chance to move on with this?
