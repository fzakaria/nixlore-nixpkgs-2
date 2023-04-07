From: "calavera" <calavera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-lambda: from 0.13.0 to 0.18.1
Date: Fri, 07 Apr 2023 15:45:10 +0000
Message-ID: <224814.rc1160789627@nixpkgs.nixlore.dev>
In-Reply-To: <224814.rc1159074423@nixpkgs.nixlore.dev>
References: <224814@nixpkgs.nixlore.dev> <224814.rc1159074423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224814#discussion_r1160789627
X-GitHub-Login: calavera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
> @@ -10,13 +10,13 @@
> [...]
>      owner = pname;
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-JwrTwCn4qXcjXjy4cPYM3WCblJS0J5Xxnc6WESMwCpU=";
> +    sha256 = "sha256-un+GQflxhMHCMH5UEeUVsYx59ryn7MR4ApooeOuhccc=";
>    };
>  
>    cargoSha256 = "sha256-p3q5S6IFQQgNp/MHGSUE1DVLFyMLWDTv/dxrUACKSWo=";

> I didn't realize a git dependency was added.

can you explain why a development dependency matters? it's **not** necessary to build the binary.
