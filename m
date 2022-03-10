From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pip-audit: init at 2.0.0
Date: Thu, 10 Mar 2022 18:50:17 +0000
Message-ID: <163588.rc824044785@nixpkgs.nixlore.dev>
In-Reply-To: <163588.rc824031524@nixpkgs.nixlore.dev>
References: <163588@nixpkgs.nixlore.dev> <163588.rc824031524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163588#discussion_r824044785
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/resolvelib/default.nix b/pkgs/development/python-modules/resolvelib/default.nix
> @@ -12,13 +13,16 @@ buildPythonPackage rec {
>    # is compatible with Ansible
>    # https://github.com/NixOS/nixpkgs/pull/128636
>    # https://github.com/ansible/ansible/blob/devel/requirements.txt
> -  version = "0.5.5";
> +  version = "0.8.1";

https://github.com/NixOS/nixpkgs/pull/133064#issuecomment-894791931

I'm not sure how to tackle that. I might as well drop maintainership for ansible, because I'm using it from pip these days.
