From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add support for powerpc64le
Date: Tue, 12 Apr 2022 04:08:22 +0000
Message-ID: <168110.rc847941530@nixpkgs.nixlore.dev>
In-Reply-To: <168110.rc847760726@nixpkgs.nixlore.dev>
References: <168110@nixpkgs.nixlore.dev> <168110.rc847760726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168110#discussion_r847941530
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py b/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py
> @@ -15,6 +15,8 @@
>      "x64": ("x86_64",),
>      "aarch64": ("aarch64",),
>      "arm": ("armv6l", "armv7l"),
> +    "ppc64": ("powerpc64",),

Removed.
