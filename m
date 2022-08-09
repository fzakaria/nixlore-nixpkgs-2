From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python310Packages.karton-core: 4.4.1 -> 5.0.0
Date: Tue, 09 Aug 2022 07:36:45 +0000
Message-ID: <185673.rc941002962@nixpkgs.nixlore.dev>
In-Reply-To: <185673.patch.0501066c2328@nixpkgs.nixlore.dev>
References: <185673@nixpkgs.nixlore.dev> <185673.patch.0501066c2328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185673#discussion_r941002962
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/karton-core/default.nix b/pkgs/development/python-modules/karton-core/default.nix
> @@ -8,16 +9,20 @@
> [...]
> -    sha256 = "sha256-smgKrFexuL0bgt/1Ikm1tpSGPJNJm7Ko68iZn3AQw5E=";
> +    hash = "sha256-0B2u2xnrGc3iQ8B9iAQ3fcovQQCPqdFsn5evgdDwg5M=";
>    };
>  
> -  propagatedBuildInputs = [ minio redis ];
> +  propagatedBuildInputs = [
> +    boto3
> +    minio

Is there any reason to keep `minio` in dependencies? It was removed and replaced by `boto3`
