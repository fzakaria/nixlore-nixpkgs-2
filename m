From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spark: init 3.2.1 and test on aarch64-linux
Date: Tue, 15 Feb 2022 00:52:38 +0000
Message-ID: <160075.rc806359648@nixpkgs.nixlore.dev>
In-Reply-To: <160075.patch.246794d5c48d@nixpkgs.nixlore.dev>
References: <160075@nixpkgs.nixlore.dev> <160075.patch.246794d5c48d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160075#discussion_r806359648
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/spark/default.nix b/pkgs/applications/networking/cluster/spark/default.nix
> @@ -45,31 +58,30 @@ let
> [...]
> -in {
> -  spark3 = spark rec {
> +in
> +{
> +  spark_3_2_1 = spark rec {
> +    pname = "spark";
> +    version = "3.2.1";
> +    # sha256 = "1jbkglnklcaa0p2wqfysai6dyvc0xadv3xvs8bxx4n3dqhgj0s53";

@ConnorBaker fix the hash
