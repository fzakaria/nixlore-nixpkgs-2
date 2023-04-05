From: "waynevanson" <waynevanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-lambda: from 0.13.0 to 0.18.1
Date: Wed, 05 Apr 2023 22:10:30 +0000
Message-ID: <224814.rc1159074423@nixpkgs.nixlore.dev>
In-Reply-To: <224814.patch.80d04027c6d0@nixpkgs.nixlore.dev>
References: <224814@nixpkgs.nixlore.dev> <224814.patch.80d04027c6d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224814#discussion_r1159074423
X-GitHub-Login: waynevanson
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

@calavera @taylor1791 

How did we get this attribute in the first place?
Do we go in the cargo lambda project and generate the git hash on `Cargo.lock`?

I assume we need to regenerate it.
