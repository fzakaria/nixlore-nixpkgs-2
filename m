From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beets: 1.4.9 -> unstable-2020-12-22
Date: Sun, 03 Jan 2021 02:22:23 +0000
Message-ID: <108275.rc550945489@nixpkgs.nixlore.dev>
In-Reply-To: <108275.patch.264f7981eefa@nixpkgs.nixlore.dev>
References: <108275@nixpkgs.nixlore.dev> <108275.patch.264f7981eefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108275#discussion_r550945489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20727,8 +20727,6 @@ in
>  
>    bristol = callPackage ../applications/audio/bristol { };
>  
> -  bs1770gain = callPackage ../applications/audio/bs1770gain { };

I would still prefer if we add a throw alias to not create any eval errors anywhere. The message should just be that the package got removed.
