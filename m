From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler: new package
Date: Fri, 01 Jul 2022 10:33:23 +0000
Message-ID: <178813.rc911842279@nixpkgs.nixlore.dev>
In-Reply-To: <178813.rc906610057@nixpkgs.nixlore.dev>
References: <178813@nixpkgs.nixlore.dev> <178813.rc906610057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178813#discussion_r911842279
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

@azahi I've tested it on macOS ;) I'm running NixOS inside Parallels and using macOS as host system.
