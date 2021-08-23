From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mirrors: refresh the mirrors list
Date: Mon, 23 Aug 2021 20:37:05 +0000
Message-ID: <135464.rc694291018@nixpkgs.nixlore.dev>
In-Reply-To: <135464.patch.1825aae2788b@nixpkgs.nixlore.dev>
References: <135464@nixpkgs.nixlore.dev> <135464.patch.1825aae2788b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135464#discussion_r694291018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -229,13 +212,6 @@
>      "http://archives.fedoraproject.org/pub/archive/fedora/"
>    ];
>  
> -  # Old SUSE distributions.  Unfortunately there is no master site,
> -  # since SUSE actually delete their old distributions (see
> -  # ftp://ftp.suse.com/pub/suse/discontinued/deleted-20070817/README.txt).
> -  oldsuse = [

Is this unused in nixpkgs?
