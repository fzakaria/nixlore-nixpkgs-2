From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Thu, 29 Apr 2021 21:39:45 +0000
Message-ID: <116365.rc623420789@nixpkgs.nixlore.dev>
In-Reply-To: <116365.rc623356365@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev> <116365.rc623356365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#discussion_r623420789
X-GitHub-Login: collares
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

Oops, yes, my bad! I didn't find these patches from a Trac issue, I just went to `build/pkgs/pynac` and copied the patches from there. I was supposed to search for the related issue later, but I forgot.
