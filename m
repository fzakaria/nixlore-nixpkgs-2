From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Tue, 09 Nov 2021 16:20:02 +0000
Message-ID: <144253.rc745783924@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.dd7f587346aa@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.dd7f587346aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r745783924
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcint/default.nix b/pkgs/development/libraries/libcint/default.nix
> @@ -9,21 +9,25 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ blas ];
>    cmakeFlags = [
>      "-DENABLE_TEST=1"
>      "-DQUICK_TEST=1"
> +

Extra new-line
