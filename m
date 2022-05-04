From: "armeenm" <armeenm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pssh: 2.3.1 -> 2.3.4
Date: Wed, 04 May 2022 20:32:46 +0000
Message-ID: <170418.rc865341004@nixpkgs.nixlore.dev>
In-Reply-To: <170418.rc859966382@nixpkgs.nixlore.dev>
References: <170418@nixpkgs.nixlore.dev> <170418.rc859966382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170418#discussion_r865341004
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pssh/default.nix b/pkgs/tools/networking/pssh/default.nix
> @@ -20,6 +20,8 @@ python2Packages.buildPythonApplication rec {
>      done
>    '';
>  
> +  doCheck = false;

The provided tests are not compatible with python3: https://github.com/lilydjwg/pssh/issues/126#issuecomment-921036363. I will mention that issue in the code.
