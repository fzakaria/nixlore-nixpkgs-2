From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: 1.37.0 -> 1.48.0
Date: Sat, 09 Jul 2022 16:59:38 +0000
Message-ID: <171560.rc917287569@nixpkgs.nixlore.dev>
In-Reply-To: <171560.patch.ea97665645dd@nixpkgs.nixlore.dev>
References: <171560@nixpkgs.nixlore.dev> <171560.patch.ea97665645dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171560#discussion_r917287569
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aws-sam-translator";
> -  version = "1.42.0";
> +  version = "1.45.0";

The translator bump should be a separate commit

please look at https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
