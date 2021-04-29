From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Thu, 29 Apr 2021 19:54:48 +0000
Message-ID: <116365.rc623356365@nixpkgs.nixlore.dev>
In-Reply-To: <116365.patch.cd215e793a0d@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev> <116365.patch.cd215e793a0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#discussion_r623356365
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/pynac/default.nix b/pkgs/applications/science/math/pynac/default.nix
> @@ -11,16 +11,36 @@
> [...]
>      owner = "pynac";
>      repo = "pynac";
>      rev = "pynac-${version}";
> -    sha256 = "09d2p74x1arkydlxy6pw4p4byi7r8q7f29w373h4d8a215kadc6d";
> +    sha256 = "sha256-1HHCIeaNE2UsJNX92UlDGLJS8I4nC/8FnwX7Y4F9HpU=";
>    };
>  
> +  patches = [

It would be good to add an upstream reference and ideally also a short description to each patch. You usually do that, so this probably just got lost in the "WIP -> let's merge this" transition ;)

I think it is not necessary to add these after the fact. The patches will likely be short lived anyway. It seems odd that we have to patch pynac for sage support given that pynac is more or less part of the sagemath project.
