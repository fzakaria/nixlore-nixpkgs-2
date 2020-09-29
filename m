From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupeguru: Fix build
Date: Tue, 29 Sep 2020 13:01:40 +0000
Message-ID: <99076.rc496697177@nixpkgs.nixlore.dev>
In-Reply-To: <99076.rc496691691@nixpkgs.nixlore.dev>
References: <99076@nixpkgs.nixlore.dev> <99076.rc496691691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99076#discussion_r496697177
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -14,6 +14,12 @@ python3Packages.buildPythonApplication rec {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [(fetchpatch {

OK, done
