From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-cid: init at 0.3.0
Date: Sat, 13 Feb 2021 00:30:18 +0000
Message-ID: <112940.rc575588185@nixpkgs.nixlore.dev>
In-Reply-To: <112940.rc575505136@nixpkgs.nixlore.dev>
References: <112940@nixpkgs.nixlore.dev> <112940.rc575505136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112940#discussion_r575588185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-cid/default.nix b/pkgs/development/python-modules/py-cid/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    owner = "ipld";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-aN7ee25ghKKa90+FoMDCdGauToePc5AzDLV3tONvh4U=";
> +  };
> +
> +  patches = [
> +    ./requirements.patch

substituteInPlace is easier to update and does not add a file to the repo. Also I grep the log for changed substituteInPlace.
