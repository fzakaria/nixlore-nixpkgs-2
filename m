From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KLU support to sundials
Date: Mon, 10 Aug 2020 10:13:15 +0000
Message-ID: <94930.rc467807848@nixpkgs.nixlore.dev>
In-Reply-To: <94930.rc467792392@nixpkgs.nixlore.dev>
References: <94930@nixpkgs.nixlore.dev> <94930.rc467792392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94930#discussion_r467807848
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikits-odes/default.nix b/pkgs/development/python-modules/scikits-odes/default.nix
> @@ -18,6 +19,8 @@ buildPythonPackage rec {
>    pname = "scikits.odes";
>    version = "2.6.1";
>  
> +  disabledIf = isPy2;

> It should be: `disabled = isPy27`.

I find it strange since isPy2 is defined as well https://github.com/NixOS/nixpkgs/blob/c6975c45c3d65bd70c6566d1dcd0604eeba1cdc4/pkgs/development/interpreters/python/default.nix#L31
