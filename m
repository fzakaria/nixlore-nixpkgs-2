From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision-bin: 0.11.1 -> 0.12.0
Date: Wed, 23 Mar 2022 07:49:11 +0000
Message-ID: <165284.rc832951077@nixpkgs.nixlore.dev>
In-Reply-To: <165284.rc832750728@nixpkgs.nixlore.dev>
References: <165284@nixpkgs.nixlore.dev> <165284.rc832750728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165284#discussion_r832951077
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/bin.nix b/pkgs/development/python-modules/torchvision/bin.nix
> @@ -25,7 +26,7 @@ in buildPythonPackage {
>  
>    src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}" or unsupported;
>  
> -  disabled = !(isPy37 || isPy38 || isPy39);
> +  disabled = !(isPy37 || isPy38 || isPy39 || isPy310);

I also find the list of supported versions to be a bit more readable personally.
