From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Pslab python lib
Date: Thu, 08 Jul 2021 00:38:58 +0000
Message-ID: <129578.rc665791502@nixpkgs.nixlore.dev>
In-Reply-To: <129578.patch.3c80b8044f0c@nixpkgs.nixlore.dev>
References: <129578@nixpkgs.nixlore.dev> <129578.patch.3c80b8044f0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129578#discussion_r665791502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pslab/default.nix b/pkgs/development/python-modules/pslab/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0iifjz7j6g982sc1id91d2krrv6zr42v2fzln9kw7nwjzg1j2j3a";
> +  };
> +
> +  disabled = isPy27;
> +
> +  # Testing requires Pil, some patches...

Please give it a try.
