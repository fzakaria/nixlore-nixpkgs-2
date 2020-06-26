From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.gdown: init at 3.11.1
Date: Fri, 26 Jun 2020 04:05:03 +0000
Message-ID: <91462.c649947779@nixpkgs.nixlore.dev>
In-Reply-To: <91462@nixpkgs.nixlore.dev>
References: <91462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91462#issuecomment-649947779
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to the readme, this is meant to also be used as an application. Do you mind adding the following to `pkgs/top-level/all-packages.nix`:
> 
> ```
>   gdown = with python3Packages; toPythonApplication gdown;
> ```
> 
> More information on this can be found [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function)

Thanks for the reference. Added it and tested it with `nix-build -A gdown` on my machine.
