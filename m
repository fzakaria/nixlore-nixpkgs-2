From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nhentai: init -> 0.4.16
Date: Thu, 26 Aug 2021 15:34:33 +0000
Message-ID: <135489.rc696747830@nixpkgs.nixlore.dev>
In-Reply-To: <135489.rc696178420@nixpkgs.nixlore.dev>
References: <135489@nixpkgs.nixlore.dev> <135489.rc696178420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135489#discussion_r696747830
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nhentai/default.nix b/pkgs/applications/misc/nhentai/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "nhentai";
> +  version = "0.4.16";
> +  doCheck = false;
> +  src = pythonPackages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-2lzrQqUx3lPM+OAUO/SwT+fAuG7kWmUnTACNUiP7d1M=";
> +  };
> +  pythonImportsCheck = [ "requests" "iso8601" "bs4" "soupsieve" "tabulate" "future"];

the value is to see if the application can be used, another alternative would be to run some of the cli commands (which don't require network)
