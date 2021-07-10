From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Pslab python lib
Date: Sat, 10 Jul 2021 00:50:25 +0000
Message-ID: <129578.rc667266640@nixpkgs.nixlore.dev>
In-Reply-To: <129578.rc665791626@nixpkgs.nixlore.dev>
References: <129578@nixpkgs.nixlore.dev> <129578.rc665791626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129578#discussion_r667266640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pslab/default.nix b/pkgs/development/python-modules/pslab/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "2.4.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0iifjz7j6g982sc1id91d2krrv6zr42v2fzln9kw7nwjzg1j2j3a";
> +  };
> +
> +  disabled = isPy27;

python2 is now extra https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python2-packages.nix
