From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Wed, 17 Aug 2022 09:48:41 +0000
Message-ID: <186975.rc947702264@nixpkgs.nixlore.dev>
In-Reply-To: <186975.patch.f301a74c435d@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.patch.f301a74c435d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r947702264
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -236,14 +236,14 @@ Its parameters are described in the example below:
> [...]
> +  imageName = "docker.io/library/busybox";
> +  imageDigest = "sha256:ef320ff10026a50cf5f0213d35537ce0041ac1d96e9b7800bafd8bc9eff6c693";
> +  sha256 = "sha256-9T6tP/xnZwaTH+qkbkVuXhCk+qZGE3WBY8T+Ug4qCmc=";
> +  finalImageName = "docker.io/library/busybox";
> +  finalImageTag = "stable-uclibc";
>    os = "linux";
> -  arch = "x86_64";
> +  arch ="arm";

```suggestion
  arch = "arm";
```
