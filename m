From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kstars: 3.4.3 -> 3.5.0
Date: Wed, 25 Nov 2020 17:16:12 +0000
Message-ID: <104848.rc530531630@nixpkgs.nixlore.dev>
In-Reply-To: <104848.rc530335885@nixpkgs.nixlore.dev>
References: <104848@nixpkgs.nixlore.dev> <104848.rc530335885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104848#discussion_r530531630
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/kstars/default.nix b/pkgs/applications/science/astronomy/kstars/default.nix
> @@ -1,30 +1,30 @@
> [...]
>    pname = "kstars";
> -  version = "3.4.3";
> +  version = "3.5.0";
>  
>    src = fetchurl {
> -    url = "https://mirrors.mit.edu/kde/stable/kstars/kstars-${version}.tar.xz";
> -    sha256 = "0j5yxg6ay6sic194skz6vjzg6yvrpb3gvypvs0frjrcjbsl1j4f8";
> +    url = "https://mirrors.ocf.berkeley.edu/kde/stable/kstars/kstars-${version}.tar.xz";

Awesome, (assuming you meant mirror://) wasnt aware of that capability. Its now correctly pointing at mirror://kde/stable/kstars/kstars-${version}.tar.xz
