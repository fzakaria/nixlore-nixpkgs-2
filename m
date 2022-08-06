From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add aws-encryption-sdk Python Package
Date: Sat, 06 Aug 2022 23:43:19 +0000
Message-ID: <178541.rc939586584@nixpkgs.nixlore.dev>
In-Reply-To: <178541.patch.02cc880a0ccc@nixpkgs.nixlore.dev>
References: <178541@nixpkgs.nixlore.dev> <178541.patch.02cc880a0ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178541#discussion_r939586584
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-encryption-sdk/default.nix b/pkgs/development/python-modules/aws-encryption-sdk/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  meta = {
> +    description = "AWS Encryption SDK implementation for Python";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ sree ];
> +    homepage = "https://github.com/aws/aws-encryption-sdk-python";
> +  };
> +
> +  doCheck = false;

Disabling checks and including pytestCheckHook is pretty misleading. Please only do one or the other on the future.
