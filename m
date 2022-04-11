From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add support for powerpc64le
Date: Mon, 11 Apr 2022 21:44:49 +0000
Message-ID: <168110.rc847760726@nixpkgs.nixlore.dev>
In-Reply-To: <168110.patch.9e4ba681fddd@nixpkgs.nixlore.dev>
References: <168110@nixpkgs.nixlore.dev> <168110.patch.9e4ba681fddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168110#discussion_r847760726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py b/pkgs/development/compilers/adoptopenjdk-bin/generate-sources.py
> @@ -15,6 +15,8 @@
>      "x64": ("x86_64",),
>      "aarch64": ("aarch64",),
>      "arm": ("armv6l", "armv7l"),
> +    "ppc64": ("powerpc64",),

Is there any reference to this? I could only find powerpc64le.
