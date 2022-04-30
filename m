From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ibis-framework: 2.1.1 -> 3.0.2
Date: Sat, 30 Apr 2022 18:53:51 +0000
Message-ID: <170756.rc862386340@nixpkgs.nixlore.dev>
In-Reply-To: <170756.rc862384870@nixpkgs.nixlore.dev>
References: <170756@nixpkgs.nixlore.dev> <170756.rc862384870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170756#discussion_r862386340
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix b/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  version = "0.14.1";
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    repo = pname;
> +    owner = "mtkennerly";

Done.
