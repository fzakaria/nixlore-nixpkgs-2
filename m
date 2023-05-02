From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vitables: init at 3.0.2
Date: Tue, 02 May 2023 17:56:26 +0000
Message-ID: <207972.rc1182869808@nixpkgs.nixlore.dev>
In-Reply-To: <207972.patch.7f8a478ceba5@nixpkgs.nixlore.dev>
References: <207972@nixpkgs.nixlore.dev> <207972.patch.7f8a478ceba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207972#discussion_r1182869808
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vitables/default.nix b/pkgs/tools/misc/vitables/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  version = "3.0.2";
> +
> +  src = fetchFromGitHub {
> +      inherit version;
> +      owner = "uvemas";
> +      repo = "ViTables";
> +      rev = "08709d4dcf9266c8ed6d8669a27a18637c27d35e";
> +      sha256 = "sha256-oxMlFP8NHM4TGlLtpRxX9joPeW3VNv3CKzKBTdw2e7U=";

```suggestion
    inherit version;
    owner = "uvemas";
    repo = "ViTables";
    rev = "08709d4dcf9266c8ed6d8669a27a18637c27d35e";
    sha256 = "sha256-oxMlFP8NHM4TGlLtpRxX9joPeW3VNv3CKzKBTdw2e7U=";
```
