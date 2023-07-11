From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensorboard: enable
Date: Tue, 11 Jul 2023 02:13:59 +0000
Message-ID: <242660.rc1259096550@nixpkgs.nixlore.dev>
In-Reply-To: <242660.rc1259087046@nixpkgs.nixlore.dev>
References: <242660@nixpkgs.nixlore.dev> <242660.rc1259087046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242660#discussion_r1259096550
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboard/default.nix b/pkgs/development/python-modules/tensorboard/default.nix
> @@ -26,7 +26,7 @@ buildPythonPackage rec {
>    pname = "tensorboard";
>    version = "2.11.0";
>    format = "wheel";
> -  disabled = pythonOlder "3.6" || pythonAtLeast "3.11";
> +  disabled = pythonOlder "3.6";

I removed `pythonAtLeast` but I believe the Nixpkgs maintainers generally prefer the `pythonOlder` bound to be present?
