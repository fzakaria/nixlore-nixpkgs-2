From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meraki: init at 1.30.0
Date: Tue, 04 Apr 2023 23:39:33 +0000
Message-ID: <222268.rc1157865131@nixpkgs.nixlore.dev>
In-Reply-To: <222268.rc1157855744@nixpkgs.nixlore.dev>
References: <222268@nixpkgs.nixlore.dev> <222268.rc1157855744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222268#discussion_r1157865131
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-s26xGwWSWB+qpOTUe8IYo53ywYOaaUWjDznFqpmRlak=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    aiohttp
> +    requests
> +    setuptools
> +  ] ++ typer.optional-dependencies.all;

I don't think so, it certainly just built without them. I think I copied this block from another package as a starter and just never removed those. I'll push a fix now.
