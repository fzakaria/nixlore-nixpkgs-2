From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wapiti: init at 3.0.4
Date: Tue, 30 Mar 2021 08:46:16 +0000
Message-ID: <117984.rc603902522@nixpkgs.nixlore.dev>
In-Reply-To: <117984.patch.2a74bb07be21@nixpkgs.nixlore.dev>
References: <117984@nixpkgs.nixlore.dev> <117984.patch.2a74bb07be21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117984#discussion_r603902522
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yaswfp/default.nix b/pkgs/development/python-modules/yaswfp/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.9.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "138w6pnn75vd3ivykc7wsafhg1izjvq9bzz1398vnss7cxrhawb1";
> +  };
> +
> +  # Tests are only available in repo

Can we fetch that repo?
