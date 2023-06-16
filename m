From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Fri, 16 Jun 2023 21:41:40 +0000
Message-ID: <224927.rc1232811322@nixpkgs.nixlore.dev>
In-Reply-To: <224927.rc1191967725@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev> <224927.rc1191967725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#discussion_r1232811322
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11692,6 +11698,7 @@ self: super: with self; {
>  
>    tensorflowWithCuda = self.tensorflow.override {
>      cudaSupport = true;
> +    cudaPackages = pkgs.cudaPackages_11_7;

Okay, done. Sorry for the long delay. I'm finally getting back to work. nixpkgs-review is on the way.
