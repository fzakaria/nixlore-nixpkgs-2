From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.APScheduler: drop Py2K support
Date: Fri, 19 Mar 2021 22:22:11 +0000
Message-ID: <116967.rc598003235@nixpkgs.nixlore.dev>
In-Reply-To: <116967.patch.12bcf91ec2a6@nixpkgs.nixlore.dev>
References: <116967@nixpkgs.nixlore.dev> <116967.patch.12bcf91ec2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116967#discussion_r598003235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/APScheduler/default.nix b/pkgs/development/python-modules/APScheduler/default.nix
> @@ -11,20 +11,19 @@
> [...]
> -, isPy3k
> +, isPy27
>  }:
>  
>  buildPythonPackage rec {
>    pname = "APScheduler";
>    version = "3.7.0";
> +  disabled = isPy27;

The package also does not support any version below 3.7.
