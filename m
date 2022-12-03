From: "TheEvilSkeleton" <TheEvilSkeleton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 2022.10.14.1 -> 2022.11.14
Date: Sat, 03 Dec 2022 21:30:05 +0000
Message-ID: <202265.rc1038873962@nixpkgs.nixlore.dev>
In-Reply-To: <202265.rc1038670190@nixpkgs.nixlore.dev>
References: <202265@nixpkgs.nixlore.dev> <202265.rc1038670190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202265#discussion_r1038873962
X-GitHub-Login: TheEvilSkeleton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/vulkan_icd.patch b/pkgs/applications/misc/bottles/vulkan_icd.patch
> @@ -1,11 +1,13 @@
> [...]
>           "/etc/vulkan",
>           "/usr/local/share/vulkan",
> -         "/usr/local/etc/vulkan"
> +-        "/usr/local/etc/vulkan"
> ++        "/usr/local/etc/vulkan",
>  +        "/run/opengl-driver/share/vulkan/",
>  +        "/run/opengl-driver-32/share/vulkan/",
>       ]

Sure, but upstreaming it would stop the need from creating a patch, no? I think it should be in upstream.
