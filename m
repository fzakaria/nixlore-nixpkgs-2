From: "klchen0112" <klchen0112@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: add darwin pkgs
Date: Mon, 30 Oct 2023 08:14:58 +0000
Message-ID: <248090.rc1375821204@nixpkgs.nixlore.dev>
In-Reply-To: <248090.rc1375326404@nixpkgs.nixlore.dev>
References: <248090@nixpkgs.nixlore.dev> <248090.rc1375326404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248090#discussion_r1375821204
X-GitHub-Login: klchen0112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/linux.nix b/pkgs/applications/misc/logseq/linux.nix
> @@ -0,0 +1,67 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, appimageTools
> +, makeWrapper
> +  # graphs will not sync without matching upstream's major electron version
> +, electron_24

I am not very familiar with Electron. As mentioned in the link [release 0.9.19](https://github.com/logseq/logseq/blob/bd36efe4f7f5b56a59a160de75708270591ffc55/package.json#L113,) the Electron version for logseq 0.9.19 is still Electron 24. Therefore, it is necessary to use Electron 24. Alternatively,we can wait for the next release of logseq, where the Electron version in the master branch is already Electron 26.
