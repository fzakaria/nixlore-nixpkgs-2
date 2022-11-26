From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipath-tools: 0.8.3 -> 0.9.3
Date: Sat, 26 Nov 2022 16:38:57 +0000
Message-ID: <199710.rc1032808387@nixpkgs.nixlore.dev>
In-Reply-To: <199710.rc1032807629@nixpkgs.nixlore.dev>
References: <199710@nixpkgs.nixlore.dev> <199710.rc1032807629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199710#discussion_r1032808387
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/multipath-tools/default.nix b/pkgs/os-specific/linux/multipath-tools/default.nix
> @@ -1,27 +1,30 @@
> [...]
> +    repo = "multipath-tools";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-pIGeZ+jB+6GqkfVN83axHIuY/BobQ+zs+tH+MkLIln0=";
>    };
>  
> -  patches = [
> -    # fix build with json-c 0.14 https://www.redhat.com/archives/dm-devel/2020-May/msg00261.html
> -    ./json-c-0.14.patch

Well caught, totally forgot to delete it.
