From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Fri, 12 May 2023 06:41:06 +0000
Message-ID: <224927.rc1191968133@nixpkgs.nixlore.dev>
In-Reply-To: <224927.rc1191967725@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev> <224927.rc1191967725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#discussion_r1191968133
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11692,6 +11698,7 @@ self: super: with self; {
>  
>    tensorflowWithCuda = self.tensorflow.override {
>      cudaSupport = true;
> +    cudaPackages = pkgs.cudaPackages_11_7;

Or, I guess,https://github.com/NixOS/nixpkgs/blob/791b63b8ab8135e25d41e8d37b732b529bdd5b32/pkgs/top-level/python-packages.nix#L11671-L11673 then
