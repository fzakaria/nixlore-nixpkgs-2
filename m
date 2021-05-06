From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pwntools: add bash completions
Date: Thu, 06 May 2021 12:21:20 +0000
Message-ID: <121907.rc627368039@nixpkgs.nixlore.dev>
In-Reply-To: <121907.patch.65a5b34b5825@nixpkgs.nixlore.dev>
References: <121907@nixpkgs.nixlore.dev> <121907.patch.65a5b34b5825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121907#discussion_r627368039
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
> @@ -39,6 +40,14 @@ buildPythonPackage rec {
>      sed -i 's/unicorn>=1.0.2rc1,<1.0.2rc4/unicorn>=1.0.2rc1/' setup.py
>    '';
> 
> +  postInstall = ''
> +    installShellCompletion --bash extra/bash_completion.d/shellcraft
> +  '';

This should be moved further down.
