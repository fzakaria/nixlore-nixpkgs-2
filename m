From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morph: 1.6.0 -> 1.7.0
Date: Wed, 27 Apr 2022 12:15:41 +0000
Message-ID: <169708.rc859723103@nixpkgs.nixlore.dev>
In-Reply-To: <169708.rc859696995@nixpkgs.nixlore.dev>
References: <169708@nixpkgs.nixlore.dev> <169708.rc859696995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169708#discussion_r859723103
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/morph/default.nix b/pkgs/tools/package-management/morph/default.nix
> @@ -1,33 +1,33 @@
> [...]
>    };
>  
>    vendorSha256 = "08zzp0h4c4i5hk4whz06a3da7qjms6lr36596vxz0d8q0n7rspr9";
>  
> -  nativeBuildInputs = [ makeWrapper go-bindata ];
> +  nativeBuildInputs = [ makeWrapper ];
>  
>    ldflags = [

@tootoobeepbeep Please notice I'm not a `commiter`.
I help with reviews by checking things, sometimes even trivial like this one, this speeds up the process.
But then a commiter has to step up to merge the PR.
I've added SuperSandro2000 to the review, he's a commiter.
