From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-buildtools: 2.2.1 -> 3.2.0
Date: Tue, 02 Jun 2020 22:58:21 +0000
Message-ID: <89357.rc434219761@nixpkgs.nixlore.dev>
In-Reply-To: <89357.patch.cd712e625e7b@nixpkgs.nixlore.dev>
References: <89357@nixpkgs.nixlore.dev> <89357.patch.cd712e625e7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89357#discussion_r434219761
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/buildtools/default.nix b/pkgs/development/tools/build-managers/bazel/buildtools/default.nix
> @@ -2,15 +2,15 @@
> [...]
>      owner = "bazelbuild";
>      repo = "buildtools";
>      rev = version;
> -    sha256 = "165jvn7r7bxivb8mpvp6dni5a5ns9a3vm6y5clyxdbjhfkll8wra";
> +    sha256 = "1zv3nagam2x1w072yiv7314183z0saabhj9g7yvlfs8ld1m01xss";
>    };
>  
>    goDeps = ./deps.nix;

From what I can tell in the repo the deps didn't change, but I don't remember how this file was generated in the first place. Especially the protobuf dependency come from a transitive dependency.
