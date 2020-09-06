From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update friture to master branch, add necessary python packages
Date: Sun, 06 Sep 2020 08:08:17 +0000
Message-ID: <93543.rc484038042@nixpkgs.nixlore.dev>
In-Reply-To: <93543.rc483212980@nixpkgs.nixlore.dev>
References: <93543@nixpkgs.nixlore.dev> <93543.rc483212980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93543#discussion_r484038042
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtmixer/default.nix b/pkgs/development/python-modules/rtmixer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, pa-ringbuffer
> +, sounddevice
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "rtmixer";
> +  version = "0.1.1";

I've added the change you suggested, but I don't understand why it is necessary (as in, I didn't get this error message). Is `buildPythonPackage` sometimes overridden globally to an earlier Python version? I thought it would always point to the same (python 3.7 or something like that).
