From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixbench: init at unstable-2023-04-12
Date: Sat, 13 May 2023 15:46:41 +0000
Message-ID: <231127.rc1193006203@nixpkgs.nixlore.dev>
In-Reply-To: <231127.rc1193002008@nixpkgs.nixlore.dev>
References: <231127@nixpkgs.nixlore.dev> <231127.rc1193002008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231127#discussion_r1193006203
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/unixbench/default.nix b/pkgs/development/tools/misc/unixbench/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    libGL
> +  ];
> +
> +  runtimeDependencies = [
> +    coreutils
> +    nettools
> +    glibc
> +    gcc

> Reference in new

I'm not quite sure about it. Does that mean the platform of these packages matches the target platform of unixbench?
