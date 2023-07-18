From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 00:17:50 +0000
Message-ID: <240498.rc1266037827@nixpkgs.nixlore.dev>
In-Reply-To: <240498.r1533850679@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.r1533850679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1266037827
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/find_outputs/__main__.py b/pkgs/development/compilers/cudatoolkit/redist/find_outputs/__main__.py
> @@ -0,0 +1,4 @@
> +from find_outputs.__main__ import main
> +
> +if __name__ == "__main__":
> +    main()

why is this file necessary?
