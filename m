From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Wed, 23 Mar 2022 04:29:31 +0000
Message-ID: <164712.rc832837238@nixpkgs.nixlore.dev>
In-Reply-To: <164712.patch.163450e36249@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev> <164712.patch.163450e36249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#discussion_r832837238
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coqui-trainer/default.nix b/pkgs/development/python-modules/coqui-trainer/default.nix
> @@ -27,20 +26,21 @@ buildPythonPackage {
> [...]
>  
> +  patches = [ ./conqui-trainer.patch ];
> +
>    propagatedBuildInputs = [
>      coqpit
>      fsspec
> -    pytorch
> +    pytorch-bin

I did this dance twice now, it is annyoing, because whenever a dependency switches between bin and src I have to follow. :facepalm:
