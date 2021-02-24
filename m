From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/add ring doorbell
Date: Wed, 24 Feb 2021 19:27:27 +0000
Message-ID: <114181.rc582240059@nixpkgs.nixlore.dev>
In-Reply-To: <114181.rc581457413@nixpkgs.nixlore.dev>
References: <114181@nixpkgs.nixlore.dev> <114181.rc581457413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114181#discussion_r582240059
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6897,6 +6897,8 @@ in {
>  
>    rig = callPackage ../development/python-modules/rig { };
>  
> +  ring_doorbell = callPackage ../development/python-modules/ring_doorbell { };

I've changed this, thanks.  I presume it should also apply to the directory name (which I changed too)?  I had to override the `pname` to use underscores for fetchPyPI.
