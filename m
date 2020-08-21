From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coolreader: init at 3.2.45
Date: Fri, 21 Aug 2020 19:46:26 +0000
Message-ID: <95923.rc474906885@nixpkgs.nixlore.dev>
In-Reply-To: <95923.patch.785df3a85a5f@nixpkgs.nixlore.dev>
References: <95923@nixpkgs.nixlore.dev> <95923.patch.785df3a85a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95923#discussion_r474906885
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coolreader/default.nix b/pkgs/applications/misc/coolreader/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "buggins";
> +    repo = pname;
> +    rev = "cr${version}";
> +    sha256 = "0nkk4d0j04yjwanjszq8h8hvx87rnwax2k6akm4bpjxwpcs4icws";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];

In new expressions, `pkg-config` should be used instead of the `pkgconfig` alias.
