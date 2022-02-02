From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-small: prune more obsolete software
Date: Wed, 02 Feb 2022 20:30:38 +0000
Message-ID: <157886.rc797988097@nixpkgs.nixlore.dev>
In-Reply-To: <157886.patch.37cfd9fef862@nixpkgs.nixlore.dev>
References: <157886@nixpkgs.nixlore.dev> <157886.patch.37cfd9fef862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157886#discussion_r797988097
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-small.nix b/pkgs/top-level/release-small.nix
> @@ -33,20 +33,17 @@ with import ./release-lib.nix { inherit supportedSystems nixpkgsArgs; };
>    classpath = linux;
>    cmake = all;
>    coreutils = all;
> -  cpio = all;

isn't that useful to deal/debug initramfs ? could be useful
