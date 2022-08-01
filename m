From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Mon, 01 Aug 2022 16:52:46 +0000
Message-ID: <179963.rc934731741@nixpkgs.nixlore.dev>
In-Reply-To: <179963.rc926781470@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.rc926781470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r934731741
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/artefacts.nix b/pkgs/development/tools/java/jprofiler/artefacts.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    x86_64-linux = {
> +      url = "https://download-gcdn.ej-technologies.com/jprofiler/jprofiler_linux_${downloadVersion}.tar.gz";
> +      hash = "sha256-x9I7l2ctquCqUymtlQpFXE6+u0Yg773qE6MvAxvCaEE=";
> +    };
> +    i686-linux = x86_64-linux;
> +    aarch64-linux = x86_64-linux;
> +    armhf-linux = x86_64-linux;

@SuperSandro2000 I don't think that `stdenv.isLinux` is good idea because agent has differnet linux distirbutives
