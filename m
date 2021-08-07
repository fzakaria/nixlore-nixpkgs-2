From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-iam: 2.2.0 -> 2.3.1
Date: Sat, 07 Aug 2021 10:11:26 +0000
Message-ID: <132960.rc684614353@nixpkgs.nixlore.dev>
In-Reply-To: <132960.patch.ab7cedeab006@nixpkgs.nixlore.dev>
References: <132960@nixpkgs.nixlore.dev> <132960.patch.ab7cedeab006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132960#discussion_r684614353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-iam/default.nix b/pkgs/development/python-modules/google-cloud-iam/default.nix
> @@ -12,11 +12,12 @@
>  
>  buildPythonPackage rec {
>    pname = "google-cloud-iam";
> -  version = "2.2.0";
> +  version = "2.3.1";
> +  disabled = isPy27;

Please use pythonOlder instead. I am sure that probably python3.5/3.6 is not supported.
