From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: apply upstream patch
Date: Wed, 24 May 2023 03:46:17 +0000
Message-ID: <233468.rc1203376892@nixpkgs.nixlore.dev>
In-Reply-To: <233468.rc1203363101@nixpkgs.nixlore.dev>
References: <233468@nixpkgs.nixlore.dev> <233468.rc1203363101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233468#discussion_r1203376892
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nixpkgs-review/default.nix b/pkgs/tools/package-management/nixpkgs-review/default.nix
> @@ -23,6 +24,14 @@ python3.pkgs.buildPythonApplication rec {
>      sha256 = "sha256-9fdoTKaYfqsAXysRwgLq44UrmOGlr5rjF5Ge93PcHDk=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-detection-of-broken-packages.patch";

thanks

opened #233728
