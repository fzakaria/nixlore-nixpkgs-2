From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] grap: init at 1.3.1
Date: Fri, 09 Apr 2021 04:26:13 +0000
Message-ID: <114129.rc610336579@nixpkgs.nixlore.dev>
In-Reply-To: <114129.rc582403863@nixpkgs.nixlore.dev>
References: <114129@nixpkgs.nixlore.dev> <114129.rc582403863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114129#discussion_r610336579
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/grap/default.nix b/pkgs/tools/security/grap/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    flex
> +    python3Packages.pefile
> +    python3Packages.pyelftools
> +    python3Packages.capstone
> +    swig4
> +    bison
> +    cmake
> +  ];

I don't know if `buildPythonPackage` is used for things that also have a lot of C++, but the suggested change above about `strictDeps` and splitting the inputs looks great to me.
