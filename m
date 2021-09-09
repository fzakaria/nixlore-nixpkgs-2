From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Thu, 09 Sep 2021 09:57:06 +0000
Message-ID: <137069.rc705177520@nixpkgs.nixlore.dev>
In-Reply-To: <137069.patch.fbb90e026bd0@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.patch.fbb90e026bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r705177520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
> @@ -5,12 +5,13 @@
> [...]
> +  version = "2.6.0";
> +  format = "wheel";
>  
>    src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "fedd729b52572fb108a98e3d97e1bac10a81d3917d2103cc20ab2a5f03beb973";
> +    inherit format pname version;
> +    sha256 = "sha256:1rrpjhk191h9ksnxvkkaj24nx48nxy08b2p47j0gwacqd9jzajjh";

Please remove the sha256: prefix.
