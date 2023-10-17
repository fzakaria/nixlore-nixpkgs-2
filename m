From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maubot: 0.4.1 -> 0.4.2
Date: Tue, 17 Oct 2023 10:07:09 +0000
Message-ID: <259688.rc1361858617@nixpkgs.nixlore.dev>
In-Reply-To: <259688.patch.3601729b71b0@nixpkgs.nixlore.dev>
References: <259688@nixpkgs.nixlore.dev> <259688.patch.3601729b71b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259688#discussion_r1361858617
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/maubot/default.nix b/pkgs/tools/networking/maubot/default.nix
> @@ -60,12 +41,12 @@ let
>  
>    maubot = python.pkgs.buildPythonPackage rec {
>      pname = "maubot";
> -    version = "0.4.1";
> -    disabled = python.pythonOlder "3.8";
> +    version = "0.4.2";
> +    disabled = python.pythonOlder "3.9";

Why? The readme still says 3.8 minimum: https://docs.mau.fi/maubot/usage/setup/index.html
