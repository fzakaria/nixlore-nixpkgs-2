From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Mon, 04 Jul 2022 23:42:30 +0000
Message-ID: <179963.rc913296450@nixpkgs.nixlore.dev>
In-Reply-To: <179963.r1027931961@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.r1027931961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r913296450
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/common.nix b/pkgs/development/tools/java/jprofiler/common.nix
> @@ -0,0 +1,90 @@
> [...]
> +    description = "JProfiler's ${component} helps you resolve performance bottlenecks";
> +    longDescription = ''
> +      JProfiler's ${component} helps you resolve performance bottlenecks,
> +      pin down memory leaks and understand threading issues.
> +    '';
> +    homepage = "https://www.ej-technologies.com/products/jprofiler/overview.html";
> +    license = licenses.unfree;
> +    platforms = lib.platforms.all;

Your `version.nix` file does not include *all* available tarballs for Nix platforms. You should specify only the ones you have tarballs for.
