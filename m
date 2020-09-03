From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 2020.03 -> 2020.07
Date: Thu, 03 Sep 2020 23:46:47 +0000
Message-ID: <94579.rc483310352@nixpkgs.nixlore.dev>
In-Reply-To: <94579.patch.48b902dcd788@nixpkgs.nixlore.dev>
References: <94579@nixpkgs.nixlore.dev> <94579.patch.48b902dcd788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94579#discussion_r483310352
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meshlab/default.nix b/pkgs/applications/graphics/meshlab/default.nix
> @@ -17,13 +19,13 @@
> [...]
> +  version = "2020.07";
>  
>    src = fetchFromGitHub {
>      owner = "cnr-isti-vclab";
>      repo = "meshlab";
> -    rev = "f3568e75c9aed6da8bb105a1c8ac7ebbe00e4536";
> -    sha256 = "17g9icgy1w67afxiljzxk94dyhj4f336gjxn0bhppd58xfqh8w4g";
> +    rev = "b56ae6f57496b9a42ae1c89638717922ba4a55e3";

I think you can use `"Meshlab-${version}"` here - they seem to tag their releases with this scheme.

The difference is that when someone sees a bump to an arbitrary commit, they have to (or _should_) go and check it's actually a genuine, mainline revision.

It also makes the job quicker for the next person to do a bump.
