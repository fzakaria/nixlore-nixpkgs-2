From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] multipass: init at 1.11.0
Date: Thu, 02 Feb 2023 18:36:01 +0000
Message-ID: <214193.rc1094929808@nixpkgs.nixlore.dev>
In-Reply-To: <214193.rc1094929657@nixpkgs.nixlore.dev>
References: <214193@nixpkgs.nixlore.dev> <214193.rc1094929657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214193#discussion_r1094929808
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/multipass/default.nix b/pkgs/tools/virtualization/multipass/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    cmake
> +    git
> +    pkg-config
> +    slang
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"

(also it might hamper `pkgs.enableDebugging`)
