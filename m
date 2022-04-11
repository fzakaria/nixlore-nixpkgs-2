From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Mon, 11 Apr 2022 09:13:31 +0000
Message-ID: <165484.rc847111992@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc836361325@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc836361325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r847111992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = "devito";
> +    owner = "devitocodes";
> +    rev = "bbad3b17be8c9061ca1967760827b2e4b1f11afe";
> +    sha256 = "1yd89jh897fkc7089smgnxmgkvwkd0bsap1i93ixmh7pwzjsbdm3";
> +  };
> +
> +  # several tests fail but they pass outside the build (I've tested it); they are also very slow.

Sounds more like LPC to me 😉 

If we can't figure them out thats not great but must work for now. Maybe pytest-xdist is needed?
