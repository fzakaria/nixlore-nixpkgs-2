From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.5.0 -> 1.6.0
Date: Mon, 24 Aug 2020 12:31:09 +0000
Message-ID: <96121.rc475564141@nixpkgs.nixlore.dev>
In-Reply-To: <96121.rc475274253@nixpkgs.nixlore.dev>
References: <96121@nixpkgs.nixlore.dev> <96121.rc475274253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96121#discussion_r475564141
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24383,6 +24383,11 @@ in
>      cudatoolkit = cudatoolkit_10_2;
>    };
>  
> +  katagoCPU = katago.override {
> +    gpuEnabled = false;
> +    eigen = eigen;

The `eigen = eigen` part?  Roger.  I'll take it out.  I know it's a no-op.  I just thought it would make the dependency clearer to a reader.
