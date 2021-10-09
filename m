From: "koenw" <koenw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockertools.buildLayeredImage fails with `jq: Argument list too long`
Date: Sat, 09 Oct 2021 00:54:10 +0000
Message-ID: <140908.c939194656@nixpkgs.nixlore.dev>
In-Reply-To: <140908@nixpkgs.nixlore.dev>
References: <140908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140908#issuecomment-939194656
X-GitHub-Login: koenw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not happen with  #122608.

I created a patch (before I read your comment) to pass the layers via the store instead via the command line. I noticed #122608 does the same, except using the discouraged`--argfile` instead of `--slurpfile`.

I submitted the patch anyway so we can fix this without waiting for #122608 to land.
