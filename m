From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flare-floss: init at 1.7.0
Date: Wed, 21 Apr 2021 00:34:30 +0000
Message-ID: <120001.rc617122902@nixpkgs.nixlore.dev>
In-Reply-To: <120001.patch.088f388bd2a6@nixpkgs.nixlore.dev>
References: <120001@nixpkgs.nixlore.dev> <120001.patch.088f388bd2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120001#discussion_r617122902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plugnplay/default.nix b/pkgs/development/python-modules/plugnplay/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "plugnplay";
> +  version = "0.5.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "877e2d2500a45aaf31e5175f9f46182088d3e2d64c1c6b9ff6c778ae0ee594c8";
> +  };
> +

missing checkPhase and pythonImportsCheck.
