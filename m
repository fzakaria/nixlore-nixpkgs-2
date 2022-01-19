From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Wed, 19 Jan 2022 01:24:13 +0000
Message-ID: <152936.rc787278195@nixpkgs.nixlore.dev>
In-Reply-To: <152936.rc785527664@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.rc785527664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r787278195
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
> @@ -0,0 +1,73 @@
> +{ pname, version, src, branchDesc, branchName

Thanks for the suggestion, I just remembered why this is here. 

The build system uses git to fetch the version number, there was an attempt to use a workaround like what was used for Yuzu to manually define the version number but I was having trouble with it and moved on for a time, see: https://github.com/NixOS/nixpkgs/blob/8a70a6808c884282161bd77706927caeac0c11e8/pkgs/misc/emulators/yuzu/base.nix#L58

I'd still like to get this working. I'll have another crack at it.
