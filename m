From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligo: 0.47.0 -> 0.53.0
Date: Tue, 11 Oct 2022 07:31:51 +0000
Message-ID: <195344.rc991913903@nixpkgs.nixlore.dev>
In-Reply-To: <195344.patch.ec829e6dcbe7@nixpkgs.nixlore.dev>
References: <195344@nixpkgs.nixlore.dev> <195344.patch.ec829e6dcbe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195344#discussion_r991913903
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ligo/default.nix b/pkgs/development/compilers/ligo/default.nix
> @@ -2,41 +2,46 @@
> [...]
> -  version = "0.47.0";
> +  version = "0.53.0-dev";
>    src = fetchFromGitLab {
>      owner = "ligolang";
>      repo = "ligo";
> -    rev = version;
> -    sha256 = "sha256-VJs0pKA99mZXhipK1bSAZmgAHvYbGbjxdI2XyJYjSm0=";
> +    rev = "2c2a029646050077e771be5485ba5a176bc8657f";

Will change this and the version as soon as it's tagged
