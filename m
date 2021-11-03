From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.2.40 -> 2.3.4
Date: Wed, 03 Nov 2021 09:58:06 +0000
Message-ID: <143689.rc741770136@nixpkgs.nixlore.dev>
In-Reply-To: <143689.patch.65b34026ba30@nixpkgs.nixlore.dev>
References: <143689@nixpkgs.nixlore.dev> <143689.patch.65b34026ba30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143689#discussion_r741770136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -40,24 +32,17 @@ let
> [...]
>      repo = "aws-cli";
>      rev = version;
> -    sha256 = "sha256-IHnNRER9ePKVI9ez15HgxLDR1n6QR0iRESgNqbxQPx8=";
> +    sha256 = "sha256-dg9Cv7PQgxqeutwGgo9QNEXoCKv9tZ9o+krJwpivJ/g=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
