From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcpuid: 0.5.1 -> 0.6.0
Date: Wed, 12 Oct 2022 23:29:22 +0000
Message-ID: <195312.rc993979260@nixpkgs.nixlore.dev>
In-Reply-To: <195312.patch.7f3ecd1f1e8a@nixpkgs.nixlore.dev>
References: <195312@nixpkgs.nixlore.dev> <195312.patch.7f3ecd1f1e8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195312#discussion_r993979260
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/libcpuid/default.nix b/pkgs/tools/misc/libcpuid/default.nix
> @@ -1,27 +1,16 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-m10LdtwBk1Lx31AJ4HixEYaCkT7EHpF9+tOV1rSA6VU=";
> +    sha256 = "sha256-XX+XFd1ehahIUGONAx2iOxetU0s6vONc7m91zEOWz5o=";
>    };
>  
> -  patches = [
> -    # Work around https://github.com/anrieff/libcpuid/pull/102.
> -    ./stdint.patch

The file should also be deleted
