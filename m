From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aioinflux: init at 0.9.0
Date: Thu, 04 Feb 2021 23:59:22 +0000
Message-ID: <111849.rc570627966@nixpkgs.nixlore.dev>
In-Reply-To: <111849.rc570113205@nixpkgs.nixlore.dev>
References: <111849@nixpkgs.nixlore.dev> <111849.rc570113205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111849#discussion_r570627966
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioinflux/default.nix b/pkgs/development/python-modules/aioinflux/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "0.9.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1jy5mcg9wdz546s9wdwsgkxhm2ac4dmphd9vz243db39j1m0a3bj";
> +  };
> +
> +  propagatedBuildInputs = [ aiohttp ciso8601 pandas ];

I kept that based on the discussion here: https://github.com/NixOS/nixpkgs/pull/70840#discussion_r344992370, but I don't really care one way or the other.
