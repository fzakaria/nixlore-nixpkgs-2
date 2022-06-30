From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lesspipe: 1.85 -> 2.05
Date: Thu, 30 Jun 2022 12:27:25 +0000
Message-ID: <178581.rc910965735@nixpkgs.nixlore.dev>
In-Reply-To: <178581.rc910932566@nixpkgs.nixlore.dev>
References: <178581@nixpkgs.nixlore.dev> <178581.rc910932566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178581#discussion_r910965735
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
> @@ -1,35 +1,35 @@
> [...]
> +
> +  postInstall = ''
> +    for f in lesspipe.sh lesscomplete; do
> +      wrapProgram "$out/bin/$f" --prefix-each PATH : "${lib.makeBinPath [ file gnused procps ]}"
> +    done
> +  '';
> +
>    src = fetchFromGitHub {

You mean `version`, `pname`, `src`, `patches`, `buildInputs`, ... attributes?
