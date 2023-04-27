From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 27 Apr 2023 10:15:02 +0000
Message-ID: <225513.rc1178941561@nixpkgs.nixlore.dev>
In-Reply-To: <225513.rc1178058668@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.rc1178058668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1178941561
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
> @@ -0,0 +1,178 @@
> [...]
> +}:
> +
> +{ extraLibs ? []
> +, precompile ? true
> +, setDefaultDepot ? true
> +, makeWrapperArgs ? ""
> +, packageOverrides ? {}
> +}@args:

I don't have a strong feeling about it either. My two cents were that most people probably won't set any arguments and that without it the interface would be closer to the one for python.
