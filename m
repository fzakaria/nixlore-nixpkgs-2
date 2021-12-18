From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynacl: switch to pytestCheckHook
Date: Sat, 18 Dec 2021 08:32:15 +0000
Message-ID: <124528.rc771800208@nixpkgs.nixlore.dev>
In-Reply-To: <124528.patch.6874b7001e4b@nixpkgs.nixlore.dev>
References: <124528@nixpkgs.nixlore.dev> <124528.patch.6874b7001e4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124528#discussion_r771800208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
> @@ -1,32 +1,40 @@
> [...]
> -, six
>  , hypothesis
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pynacl";
>    version = "1.4.0";
> +  disabled = pythonOlder "3.6";

That only applies to the next release but since it is only python2 🤷🏼
