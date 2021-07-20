From: "arcz" <arcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Tue, 20 Jul 2021 17:57:14 +0000
Message-ID: <126990.rc673359466@nixpkgs.nixlore.dev>
In-Reply-To: <126990.r710914321@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.r710914321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r673359466
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ippcrypto/default.nix b/pkgs/os-specific/linux/ippcrypto/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  texinfo
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "ippcrypto";
> +  version = "ippcp_2020u3";
> +  src = fetchFromGitHub {
> +    owner = "sbellem";

Can we use the intel repository and add the changes as patch? It's more transparent this way. If you opened a PR it can be downloaded as a patch.
