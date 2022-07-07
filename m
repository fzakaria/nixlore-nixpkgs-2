From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trectools: init at 0.0.49
Date: Thu, 07 Jul 2022 11:25:43 +0000
Message-ID: <180500.rc915762710@nixpkgs.nixlore.dev>
In-Reply-To: <180500.patch.bcfdde613d86@nixpkgs.nixlore.dev>
References: <180500@nixpkgs.nixlore.dev> <180500.patch.bcfdde613d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180500#discussion_r915762710
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trectools/default.nix b/pkgs/development/python-modules/trectools/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, scipy
> +, lxml
> +, matplotlib
> +, sarge
> +}:
> +
> +let
> +  bs4 = buildPythonPackage rec {

I had to add the bs4 package instead of beautifulsoup4 because of the requirements in trectools. If anyone has a better idea of how to solve this issue, please feel free to reach out and correct me.
