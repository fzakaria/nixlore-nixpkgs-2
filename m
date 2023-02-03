From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgovirt: 0.3.8 -> 0.3.9, virt-viewer: touchups
Date: Fri, 03 Feb 2023 18:20:28 +0000
Message-ID: <214384.rc1096116750@nixpkgs.nixlore.dev>
In-Reply-To: <214384.patch.d8ed555748b0@nixpkgs.nixlore.dev>
References: <214384@nixpkgs.nixlore.dev> <214384.patch.d8ed555748b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214384#discussion_r1096116750
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libgovirt/default.nix b/pkgs/applications/virtualization/libgovirt/default.nix
> @@ -1,46 +1,46 @@
> [...]
> -
> -  buildInputs = [
> -    libsoup
> +    ninja
>    ];
>  
>    propagatedBuildInputs = [
> -    glib

Why is this no longer propagated?

It is better not to rely on propagated dependencies of dependencies for explicit dependencies, since the former can change.
