From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Pslab python lib
Date: Thu, 15 Jul 2021 21:44:10 +0000
Message-ID: <129578.rc670825393@nixpkgs.nixlore.dev>
In-Reply-To: <129578.rc665791502@nixpkgs.nixlore.dev>
References: <129578@nixpkgs.nixlore.dev> <129578.rc665791502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129578#discussion_r670825393
X-GitHub-Login: viric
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

I learnt that tests are not included in the pypi archive again. Noted.

Apparently all pypi archives I touched lacked tests. I didn't expect they trim tests out. When I was trying to run the tests I was always using a git clone of the repository and I didn't imagine the pypi archive being much different.
