From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 2022.10.14.1 -> 2022.11.14
Date: Wed, 07 Dec 2022 00:38:42 +0000
Message-ID: <202265.rc1041626516@nixpkgs.nixlore.dev>
In-Reply-To: <202265.rc1038670190@nixpkgs.nixlore.dev>
References: <202265@nixpkgs.nixlore.dev> <202265.rc1038670190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202265#discussion_r1041626516
X-GitHub-Login: SuperSandro2000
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

upstream only really wants to support their flatpack distribution so I don't think we need to invest much time here.
