From: "jperras" <jperras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] black-macchiato: init at 1.3.0
Date: Thu, 03 Sep 2020 02:02:51 +0000
Message-ID: <96976.rc482648320@nixpkgs.nixlore.dev>
In-Reply-To: <96976.rc482586757@nixpkgs.nixlore.dev>
References: <96976@nixpkgs.nixlore.dev> <96976.rc482586757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96976#discussion_r482648320
X-GitHub-Login: jperras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black-macchiato/default.nix b/pkgs/development/python-modules/black-macchiato/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.3.0";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner  = "wbolster";
> +    repo   = pname;
> +    rev    = "version";

Ah, my mistake – I should have caught that! Fixing.
