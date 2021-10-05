From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmark: 0.30.1 -> 0.30.2
Date: Tue, 05 Oct 2021 21:50:28 +0000
Message-ID: <140511.rc722733198@nixpkgs.nixlore.dev>
In-Reply-To: <140511.patch.b649af00fb98@nixpkgs.nixlore.dev>
References: <140511@nixpkgs.nixlore.dev> <140511.patch.b649af00fb98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140511#discussion_r722733198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cmark/default.nix b/pkgs/development/libraries/cmark/default.nix
> @@ -2,28 +2,19 @@
> [...]
>      rev = version;
> -    sha256 = "sha256-UjDM2N6gCwO94F1nW3qCP9JX42MYAicAuGTKAXMy1Gg=";
> +    sha256 = "sha256-IkNybUe/XYwAvPowym3aqfVyvNdw2t/brRjhOrjVRpA=";
>    };
>  
> -  patches = [
> -    # Fix libcmark.pc paths (should be incorporated next release)
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
