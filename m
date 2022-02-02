From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-small: prune more obsolete software
Date: Wed, 02 Feb 2022 22:27:34 +0000
Message-ID: <157886.rc798065720@nixpkgs.nixlore.dev>
In-Reply-To: <157886.rc797988097@nixpkgs.nixlore.dev>
References: <157886@nixpkgs.nixlore.dev> <157886.rc797988097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157886#discussion_r798065720
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-small.nix b/pkgs/top-level/release-small.nix
> @@ -33,20 +33,17 @@ with import ./release-lib.nix { inherit supportedSystems nixpkgsArgs; };
>    classpath = linux;
>    cmake = all;
>    coreutils = all;
> -  cpio = all;

It seemed to have a lot of overlap with `gnutar`. And `libarchive` seems to one-up it in almost every use case
