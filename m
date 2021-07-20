From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Tue, 20 Jul 2021 18:05:30 +0000
Message-ID: <126990.rc673364903@nixpkgs.nixlore.dev>
In-Reply-To: <126990.r710914321@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.r710914321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r673364903
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgxsdk/default.nix b/pkgs/os-specific/linux/sgxsdk/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  openssl,
> +  perl,
> +  python3,
> +  texinfo
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "sgxsdk";

I think `sgx-sdk` would be clearer
