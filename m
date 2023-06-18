From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.torchdata: init at 0.3.0a1-e86cedc
Date: Sun, 18 Jun 2023 13:35:02 +0000
Message-ID: <160213.rc1233295698@nixpkgs.nixlore.dev>
In-Reply-To: <160213.patch.0d35c273cb14@nixpkgs.nixlore.dev>
References: <160213@nixpkgs.nixlore.dev> <160213.patch.0d35c273cb14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160213#discussion_r1233295698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchdata/default.nix b/pkgs/development/python-modules/torchdata/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  pname = "torchdata";
> +  version = "0.3.0a1-e86cedc";
> +
> +  src = fetchFromGitHub {
> +    owner = "pytorch";
> +    repo = "data";
> +    # rev = "v${version}";
> +    rev = "e86cedc5ffd024ea293f541fc77e8a3b4856c8c9"; # git branch release/0.3.0

Can this be changed back?
