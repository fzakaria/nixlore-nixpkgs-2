From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wander: 0.8.0 -> 0.8.2
Date: Sun, 11 Dec 2022 18:05:42 +0000
Message-ID: <205577.rc1045275045@nixpkgs.nixlore.dev>
In-Reply-To: <205577.patch.70ebc593614c@nixpkgs.nixlore.dev>
References: <205577@nixpkgs.nixlore.dev> <205577.patch.70ebc593614c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205577#discussion_r1045275045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/wander/default.nix b/pkgs/tools/admin/wander/default.nix
> @@ -2,24 +2,17 @@
> [...]
> -    sha256 = "sha256-G/TrfnmEyomdUCN5nUS9v5iqeUzgZzMLUZnfroQLZuk=";
> +    sha256 = "sha256-BcjK1GNj6URk6PmZIqG/t6vvy5ZXo3Z6wDqY1kbLSfw=";
>    };
>  
>    vendorSha256 = "sha256-iTaZ5/0UrLJ3JE3FwQpvjKKrhqklG4n1WFTJhWfj/rI=";
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
