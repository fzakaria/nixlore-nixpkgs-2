From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Sun, 08 Nov 2020 22:53:41 +0000
Message-ID: <101933.rc519488991@nixpkgs.nixlore.dev>
In-Reply-To: <101933.rc514579091@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev> <101933.rc514579091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#discussion_r519488991
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.5.nix b/pkgs/development/compilers/julia/1.5.nix
> @@ -0,0 +1,163 @@
> [...]
> +     url = "https://github.com/JuliaLang/julia/releases/download/v1.5.2/julia-1.5.2-full.tar.gz";
> +     # url = "https://github.com/JuliaLang/julia/releases/download/v${majorVersion}.${minorVersion}.${maintenanceVersion}/julia-${majorVersion}.${minorVersion}.${maintenanceVersion}-full.tar.gz";
> +     sha256 = src_sha256;
> +   };
> +
> +  prePatch = ''
> +    export PATH=$PATH:${cmake}/bin
> +    '';

@cstich besides this little nitpick everything looks good to me. Only could you please squash the commits?
