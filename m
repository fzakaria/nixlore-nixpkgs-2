From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: enable c++ bindings
Date: Fri, 07 Aug 2020 09:51:21 +0000
Message-ID: <94829.rc466940202@nixpkgs.nixlore.dev>
In-Reply-To: <94829.patch.3f13e1af0d18@nixpkgs.nixlore.dev>
References: <94829@nixpkgs.nixlore.dev> <94829.patch.3f13e1af0d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94829#discussion_r466940202
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -14,6 +14,8 @@
>  # Enable libfabric support (necessary for Omnipath networks) on x86_64 linux
>  , fabricSupport ? stdenv.isLinux && stdenv.isx86_64
>  
> +# enable C++ bindings
> +, enableCpp ? false

We may not need to make it conditional but it can always be enabled. I will run nixpkgs-review on it to see if that affects other packages.
