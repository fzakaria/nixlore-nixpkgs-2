From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Fri, 19 Aug 2022 08:40:07 +0000
Message-ID: <186975.rc949950094@nixpkgs.nixlore.dev>
In-Reply-To: <186975.rc949489229@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev> <186975.rc949489229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#discussion_r949950094
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -257,20 +258,19 @@ pullImage {
>  
>  - `sha256` is the checksum of the whole fetched image. This argument is required.
>  
> -- `os`, if specified, is the operating system of the fetched image. By default it's `linux`.
> -
> -- `arch`, if specified, is the cpu architecture of the fetched image. By default it's `x86_64`.
> +The host information (arch and cpu variant if available) will be used to fetch the correct image. The target os is set to `linux` by default and can't be changed to another os.

Thanks for the tip, I didn't know the special meaning of that word in this context :sweat_smile:
