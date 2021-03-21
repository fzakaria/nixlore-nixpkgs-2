From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dwdwfsapi: init at 1.0.3
Date: Sun, 21 Mar 2021 16:38:58 +0000
Message-ID: <117121.rc598305568@nixpkgs.nixlore.dev>
In-Reply-To: <117121.patch.b96a0d045a97@nixpkgs.nixlore.dev>
References: <117121@nixpkgs.nixlore.dev> <117121.patch.b96a0d045a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117121#discussion_r598305568
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dwdwfsapi/default.nix b/pkgs/development/python-modules/dwdwfsapi/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-PX1b1msaZH8HKVBo3GU7TOr8Lo7INLjjJBkDHHs6mzk=";
> +  };
> +
> +  propagatedBuildInputs = [ requests ciso8601 ];

One dependency per line, to improve diffs and merges.
