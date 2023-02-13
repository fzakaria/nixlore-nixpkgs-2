From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.prometheus-client: 0.15.0 -> 0.16.0
Date: Mon, 13 Feb 2023 18:19:08 +0000
Message-ID: <215880.rc1104861523@nixpkgs.nixlore.dev>
In-Reply-To: <215880.rc1104858584@nixpkgs.nixlore.dev>
References: <215880@nixpkgs.nixlore.dev> <215880.rc1104858584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215880#discussion_r1104861523
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-client/default.nix b/pkgs/development/python-modules/prometheus-client/default.nix
> @@ -16,7 +16,7 @@ buildPythonPackage rec {
>      owner = "prometheus";
>      repo = "client_python";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-LabvQMNiRH4jclMnN0P4M3w25NQasNQEu1HWvRDQQ2o=";
> +    sha256 = "sha256-FYQE0toy5VFKNVadSsxG/5NCRANYJOcVR4bGPrCAxvc=";

Thanks, will update that.  

I do see a oblique reference to the preference for `hash` over `sha256` at https://nixos.wiki/wiki/Nix_Hash
I had used `sha256` since when I tried to compute the value using `lib.fakeSha256` it wasn't able to determine the has value.

Is there a better way of identifying the correct hash when using the `hash` attribute?
