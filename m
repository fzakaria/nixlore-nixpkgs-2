From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gperftools: can't be installed in mac OS (blocking mongodb)
Date: Tue, 19 Jan 2021 13:05:51 +0000
Message-ID: <109903.c762827750@nixpkgs.nixlore.dev>
In-Reply-To: <109903@nixpkgs.nixlore.dev>
References: <109903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109903#issuecomment-762827750
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It [appears](https://hydra.nixos.org/job/nixpkgs/trunk/gperftools.x86_64-darwin) to be a recent regression.  I don't have any macOS and don't know the platform well.  If you add `--keep-failed` to the nix command, perhaps that `config.log` will be helpful.
