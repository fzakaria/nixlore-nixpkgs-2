From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trectools: init at 0.0.49
Date: Sun, 31 Jul 2022 13:13:33 +0000
Message-ID: <180500.rc933985543@nixpkgs.nixlore.dev>
In-Reply-To: <180500.rc933855955@nixpkgs.nixlore.dev>
References: <180500@nixpkgs.nixlore.dev> <180500.rc933855955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180500#discussion_r933985543
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trectools/default.nix b/pkgs/development/python-modules/trectools/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  version = "0.0.49";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "joaopalotti";
> +    repo = pname;
> +    rev = "5c1d56e9cf955f45b5a1780ee6a82744d31e7a79";

Thanks for creating the issue :+1:
