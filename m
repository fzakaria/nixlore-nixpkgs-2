From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: 12.0.1 -> 13.0.0
Date: Mon, 04 Sep 2023 09:19:10 +0000
Message-ID: <252624.rc1314668273@nixpkgs.nixlore.dev>
In-Reply-To: <252624.rc1314269083@nixpkgs.nixlore.dev>
References: <252624@nixpkgs.nixlore.dev> <252624.rc1314269083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252624#discussion_r1314668273
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -181,6 +181,8 @@ buildPythonPackage rec {
>    };
>  
>    meta = with lib; {
> +    # Not compatible with pyarrow13 yet.
> +    broken = true;

Done.
