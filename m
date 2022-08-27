From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: fix source fetching
Date: Sat, 27 Aug 2022 01:30:51 +0000
Message-ID: <172786.rc956518900@nixpkgs.nixlore.dev>
In-Reply-To: <172786.patch.75efb8267438@nixpkgs.nixlore.dev>
References: <172786@nixpkgs.nixlore.dev> <172786.patch.75efb8267438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172786#discussion_r956518900
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -21,12 +21,12 @@
>  
>  { fullVersion
>  , url
> -, hash ? null
> -, sha256 ? null
> +, hash ? ""
> +, sha256 ? ""

why do we still need both of these? can we not just standardize on `hash`?
