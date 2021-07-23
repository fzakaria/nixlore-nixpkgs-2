From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Pslab python lib
Date: Fri, 23 Jul 2021 20:32:20 +0000
Message-ID: <129578.rc675851126@nixpkgs.nixlore.dev>
In-Reply-To: <129578.rc674794233@nixpkgs.nixlore.dev>
References: <129578@nixpkgs.nixlore.dev> <129578.rc674794233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129578#discussion_r675851126
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pslab/default.nix b/pkgs/development/python-modules/pslab/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "2.4.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0iifjz7j6g982sc1id91d2krrv6zr42v2fzln9kw7nwjzg1j2j3a";
> +  };
> +
> +  # Tests not included in the pypi archive

They have broken tests upstream afaiu. It's a bit annoying. I'll have to patch to make (some) tests go.
