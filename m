From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-small: prune more obsolete software
Date: Thu, 03 Feb 2022 00:12:59 +0000
Message-ID: <157886.rc798117707@nixpkgs.nixlore.dev>
In-Reply-To: <157886.rc797988097@nixpkgs.nixlore.dev>
References: <157886@nixpkgs.nixlore.dev> <157886.rc797988097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157886#discussion_r798117707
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

These assumptions are based upon https://www.gnu.org/software/cpio/

I haven't actually heard of the tool before today.
