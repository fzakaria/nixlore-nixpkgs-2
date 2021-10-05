From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmark: 0.30.1 -> 0.30.2
Date: Tue, 05 Oct 2021 22:37:49 +0000
Message-ID: <140511.rc722756287@nixpkgs.nixlore.dev>
In-Reply-To: <140511.rc722733198@nixpkgs.nixlore.dev>
References: <140511@nixpkgs.nixlore.dev> <140511.rc722733198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140511#discussion_r722756287
X-GitHub-Login: smancill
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

Ugh, it's the second PR I forget to do that. Fixed.
