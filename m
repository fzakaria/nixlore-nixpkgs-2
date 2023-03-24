From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.pysam: Fix build
Date: Fri, 24 Mar 2023 15:44:18 +0000
Message-ID: <222906.rc1147763228@nixpkgs.nixlore.dev>
In-Reply-To: <222906.rc1147755424@nixpkgs.nixlore.dev>
References: <222906@nixpkgs.nixlore.dev> <222906.rc1147755424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222906#discussion_r1147763228
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
> @@ -75,6 +76,7 @@ buildPythonPackage rec {
>  
>      # Deselect tests that are known to fail due to upstream issues
>      # See https://github.com/pysam-developers/pysam/issues/961
> +    # See https://github.com/pysam-developers/pysam/issues/1151
>      py.test \

I have changed the commit message and read the message at https://github.com/NixOS/nixpkgs/blob/09b8e7b19320aef0b62312dc5f8668d4ef660ba6/pkgs/development/python-modules/pysam/default.nix#L56-L57 which is why I followed the rest of the disabled tests in the file
