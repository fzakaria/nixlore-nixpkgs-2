From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd: improve tests
Date: Tue, 03 May 2022 10:39:07 +0000
Message-ID: <171382.rc863654918@nixpkgs.nixlore.dev>
In-Reply-To: <171382.patch.56ab4f61bc8f@nixpkgs.nixlore.dev>
References: <171382@nixpkgs.nixlore.dev> <171382.patch.56ab4f61bc8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171382#discussion_r863654918
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lxd.nix b/nixos/tests/lxd.nix
> @@ -1,79 +1,18 @@
> [...]
> -    name = "alpine-meta-${arch}";
> -    version = "3.12";
> -    unpackPhase = "true";
> -    buildPhase = ''
> -      runHook preBuild
> -
> -      tar xvf ${alpine-meta-x86}
> -      sed -i 's/architecture: .*/architecture: ${arch}/' metadata.yaml

great to be rid of this!
