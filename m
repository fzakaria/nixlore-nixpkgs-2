From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ical2orgpy: 0.4.0 -> 0.5
Date: Wed, 27 Sep 2023 06:57:19 +0000
Message-ID: <257379.rc1338131416@nixpkgs.nixlore.dev>
In-Reply-To: <257379.patch.913a580e08a3@nixpkgs.nixlore.dev>
References: <257379@nixpkgs.nixlore.dev> <257379.patch.913a580e08a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257379#discussion_r1338131416
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ical2orgpy/default.nix b/pkgs/tools/misc/ical2orgpy/default.nix
> @@ -1,31 +1,41 @@
> [...]
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "sha256-7/kWW1oTSJXPJtN02uIDrFdNJ9ExKRUa3tUNA0oJSoc=";
> -  };
> +  format = "setuptools";
>  
> -  disabled = python3Packages.pythonOlder "3.9";
> +  src = fetchFromGitHub {

Why is that preferred over `fetchPypi`?
