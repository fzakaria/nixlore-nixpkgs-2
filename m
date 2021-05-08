From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.b2sdk: 1.6.0 -> 1.7.0
Date: Sat, 08 May 2021 03:07:35 +0000
Message-ID: <122138.rc628689563@nixpkgs.nixlore.dev>
In-Reply-To: <122138.patch.21e0036ad3fa@nixpkgs.nixlore.dev>
References: <122138@nixpkgs.nixlore.dev> <122138.patch.21e0036ad3fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122138#discussion_r628689563
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rst2ansi/default.nix b/pkgs/development/python-modules/rst2ansi/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0vzy6gd60l79ff750scl0sz48r1laalkl6md6dwzah4dcadgn5qv";
> +  };
> +
> +  propagatedBuildInputs = [ docutils ];
> +
> +  doCheck = true;
> +

default behavior
```suggestion
```
