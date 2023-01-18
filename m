From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Wed, 18 Jan 2023 13:10:00 +0000
Message-ID: <206995.rc1073513001@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1073507734@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1073507734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1073513001
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/rdc/default.nix b/pkgs/development/tools/misc/rdc/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    rocm-smi
> +    rocm-runtime
> +    libcap
> +    grpc
> +    protobuf

I believe so.
