From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: 0.10.1 -> 0.11.0
Date: Fri, 16 Apr 2021 18:06:11 +0000
Message-ID: <118819.rc615034512@nixpkgs.nixlore.dev>
In-Reply-To: <118819.rc614961471@nixpkgs.nixlore.dev>
References: <118819@nixpkgs.nixlore.dev> <118819.rc614961471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118819#discussion_r615034512
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tremor-rs/default.nix b/pkgs/tools/misc/tremor-rs/default.nix
> @@ -3,22 +3,29 @@
> [...]
>    nativeBuildInputs = [ cmake pkg-config installShellFiles ];
>  
>    buildInputs = [ openssl ];
>  
> +  # TODO export TREMOR_PATH($out/lib) variable
>    postInstall = ''
> +    # Remove the static archive and the dynamic library
> +    rm -rf $out/lib

I'm not sure. I'll ask on the Discord server and let you know.
