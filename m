From: "xfnw" <xfnw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.datasets: update inputs
Date: Thu, 21 Apr 2022 16:58:21 +0000
Message-ID: <169555.rc855400705@nixpkgs.nixlore.dev>
In-Reply-To: <169555.patch.091a1b3aa18a@nixpkgs.nixlore.dev>
References: <169555@nixpkgs.nixlore.dev> <169555.patch.091a1b3aa18a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169555#discussion_r855400705
X-GitHub-Login: xfnw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataset/default.nix b/pkgs/development/python-modules/dataset/default.nix
> @@ -1,22 +1,28 @@
> [...]
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.7";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-TDZ6fAqFxOdI79o07uMAw/zD8HbHXDKQt0mnoFM1yEc=";
> +    hash = "sha256-TDZ6fAqFxOdI79o07uMAw/zD8HbHXDKQt0mnoFM1yEc=";

is there a specific reason to set `hash` instead of `sha256`?
