From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] processing: 3 -> 4.1.1
Date: Wed, 30 Nov 2022 15:37:57 +0000
Message-ID: <192148.rc1036128969@nixpkgs.nixlore.dev>
In-Reply-To: <192148.patch.68ef099f5343@nixpkgs.nixlore.dev>
References: <192148@nixpkgs.nixlore.dev> <192148.patch.68ef099f5343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192148#discussion_r1036128969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,73 +1,78 @@
> [...]
> +    sha256 = "NVMYiCd+koNCJ6X3EiRx1Aj+T5uAMSJ9juMmB5Os+zc=";
> +  };
>  
> +in
>  stdenv.mkDerivation rec {
>    pname = "processing";
> -  version = "3.5.4";
> +  version = "1286-4.0.1";

Isn't 1286 just the build number?
