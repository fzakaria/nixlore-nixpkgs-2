From: "simeoncarstens" <simeoncarstens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.tensorflow-probability: 0.8.0 -> 0.15.0
Date: Mon, 24 Jan 2022 09:30:20 +0000
Message-ID: <156027.rc790553704@nixpkgs.nixlore.dev>
In-Reply-To: <156027.rc790207903@nixpkgs.nixlore.dev>
References: <156027@nixpkgs.nixlore.dev> <156027.rc790207903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156027#discussion_r790553704
X-GitHub-Login: simeoncarstens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-sonnet/default.nix b/pkgs/development/python-modules/dm-sonnet/default.nix
> @@ -81,6 +81,7 @@ in buildPythonPackage {
>    '';
>  
>    meta = with lib; {
> +    broken = true; # depends on older TensorFlow version than is currently packaged

Good to know, thanks! Amended the `dm-sonnet` / `pymc3` commits accordingly.
