From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2021-04-22T15-44-28Z -> 2021-05-11T23-27-41Z
Date: Sat, 15 May 2021 18:14:35 +0000
Message-ID: <123130.rc632989862@nixpkgs.nixlore.dev>
In-Reply-To: <123130.patch.a70ed465bc5c@nixpkgs.nixlore.dev>
References: <123130@nixpkgs.nixlore.dev> <123130.patch.a70ed465bc5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123130#discussion_r632989862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
> @@ -15,16 +15,16 @@ let
> [...]
> -    sha256 = "147a4vgf2hdpbndska443axzvxx56bmc0011m3cq4ca1vm783k8q";
> +    sha256 = "0yljq4lm9maz73ha9m38ljv977999p57rfkzybgzbjjrijgszm2b";
>    };
>  
> -  vendorSha256 = "0qj1zab97q8s5gy7a304wqi832y8m083cnk8hllz8lz9yjcw6q92";
> +  vendorSha256 = "1dm8nbg86zvxakc7h4dafqb035sc5x6viz8p409l22l695qrp6bi";
>  
>    doCheck = false;

Please change patchPhase to postPatch.
