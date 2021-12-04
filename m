From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Sat, 04 Dec 2021 13:03:03 +0000
Message-ID: <146058.rc762424620@nixpkgs.nixlore.dev>
In-Reply-To: <146058.patch.6c2369d20f72@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev> <146058.patch.6c2369d20f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#discussion_r762424620
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx-sdk/samples.nix b/pkgs/os-specific/linux/sgx-sdk/samples.nix
> @@ -0,0 +1,57 @@
> [...]
> +    sourceRoot = "${sgx-sdk.name}/share/SampleCode/${name}";
> +
> +    buildInputs = [
> +      sgx-sdk
> +    ];
> +
> +    buildFlags = [
> +      "SGX_MODE=SIM"

Does this run on amd cpus or on intel CPUs without SGX as well?
