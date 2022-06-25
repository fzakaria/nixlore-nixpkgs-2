From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler: new package
Date: Sat, 25 Jun 2022 11:35:28 +0000
Message-ID: <178813.rc906671500@nixpkgs.nixlore.dev>
In-Reply-To: <178813.rc906610057@nixpkgs.nixlore.dev>
References: <178813@nixpkgs.nixlore.dev> <178813.rc906610057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178813#discussion_r906671500
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    description = "JProfiler's intuitive UI helps you resolve performance bottlenecks";
> +    longDescription = ''
> +      JProfiler's intuitive UI helps you resolve performance bottlenecks,
> +      pin down memory leaks and understand threading issues.
> +    '';
> +    homepage = "https://www.ej-technologies.com/products/jprofiler/overview.html";
> +    license = licenses.unfree;
> +    platforms = platforms.linux;

@azahi it supports different platforms but via different distributives which includes some different pre-build library which is used via JNA/JNI interface.

It is possible to install from linux's `.tar.gz` to macOS for example but some feature might not work.

To be honest I never tried.
