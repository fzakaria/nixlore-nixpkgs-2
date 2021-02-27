From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prs: init at 0.2.2
Date: Sat, 27 Feb 2021 13:17:16 +0000
Message-ID: <114561.rc584121040@nixpkgs.nixlore.dev>
In-Reply-To: <114561.patch.38aa907d46c4@nixpkgs.nixlore.dev>
References: <114561@nixpkgs.nixlore.dev> <114561.patch.38aa907d46c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114561#discussion_r584121040
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/prs/default.nix b/pkgs/tools/security/prs/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = "prs";
> +    rev = "v${version}";
> +    sha256 = "0nicvcc94ks7mvbjjf0iyym952v5c1wifwjfh7bq5rf7kswj3j0p";
> +  };
> +
> +  cargoSha256 = "1rrlzy55yvfidica0v36rhn5yigc7aj3fc18dmmsv203v91n6c25";
> +
> +  #cargoBuildFlags = [ "--features" "backend-gpgme" ];

I get
```
error: --features is not allowed in the root of a virtual workspace
```
if I enable this.
