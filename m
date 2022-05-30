From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 1.6.0 -> 1.7.1
Date: Mon, 30 May 2022 07:25:00 +0000
Message-ID: <170781.rc884501374@nixpkgs.nixlore.dev>
In-Reply-To: <170781.patch.138a94228d10@nixpkgs.nixlore.dev>
References: <170781@nixpkgs.nixlore.dev> <170781.patch.138a94228d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170781#discussion_r884501374
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -34,11 +38,11 @@ let
>  in
>  py.pkgs.pythonPackages.buildPythonApplication rec {
>    pname = "paperless-ngx";
> -  version = "1.6.0";
> +  version = "1.7.1";
>  
>    src = fetchurl {

I'd suggest adding a comment here, why we don't use fetchFromGithub (e.g. frontend already built and included)
