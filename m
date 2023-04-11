From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Tue, 11 Apr 2023 20:46:38 +0000
Message-ID: <221652.rc1163313592@nixpkgs.nixlore.dev>
In-Reply-To: <221652.patch.6d777202f4e4@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev> <221652.patch.6d777202f4e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#discussion_r1163313592
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11890,6 +11890,8 @@ self: super: with self; {
>  
>    trove-classifiers = callPackage ../development/python-modules/trove-classifiers { };
>  
> +  triton-bin = callPackage ../development/python-modules/triton/bin.nix { };

Similarly, I suggest we rename this into `openai-triton-bin`
