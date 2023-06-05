From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Mon, 05 Jun 2023 08:53:09 +0000
Message-ID: <224927.rc1217746841@nixpkgs.nixlore.dev>
In-Reply-To: <224927.rc1191967725@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev> <224927.rc1191967725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#discussion_r1217746841
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11692,6 +11698,7 @@ self: super: with self; {
>  
>    tensorflowWithCuda = self.tensorflow.override {
>      cudaSupport = true;
> +    cudaPackages = pkgs.cudaPackages_11_7;

@nviets maybe you could operate this change so that I can directly test it on my hardware.
