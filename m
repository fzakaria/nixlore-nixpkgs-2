From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Wed, 06 Jul 2022 19:35:47 +0000
Message-ID: <179963.rc915190411@nixpkgs.nixlore.dev>
In-Reply-To: <179963.patch.26fc203d4056@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.patch.26fc203d4056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r915190411
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/default.nix b/pkgs/development/tools/java/jprofiler/default.nix
> @@ -1,45 +1,45 @@
> [...]
>      longDescription = ''
> -      JProfiler's intuitive UI helps you resolve performance bottlenecks,
> +      JProfiler's ${component} helps you resolve performance bottlenecks,
>        pin down memory leaks and understand threading issues.
>      '';
>      homepage = "https://www.ej-technologies.com/products/jprofiler/overview.html";
>      license = licenses.unfree;
> +    platforms = with lib.platforms; linux ++ darwin;

This is the default.
```suggestion
```
