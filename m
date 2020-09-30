From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fsspec: fix tests on linux
Date: Wed, 30 Sep 2020 15:43:54 +0000
Message-ID: <99178.c701474929@nixpkgs.nixlore.dev>
In-Reply-To: <99178@nixpkgs.nixlore.dev>
References: <99178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99178#issuecomment-701474929
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer `fsspec` still doesn't want to build on hydra but I am getting theresmiley. Do you know any method to test this on hydra before merging?
> And what are your thoughts about `pytestFlagsArray = [ "--rootdir=$(mktemp -d)" ];`? Wouldn't it make sense to run each derivations tests in its own directory as a default? On darwin this is already the default as the test `rootdir` is automatically set to something like `/private/tmp/nix-build-${drvName}-drv-0`.

I do not, but this builds fine for me for both 37 and 38
