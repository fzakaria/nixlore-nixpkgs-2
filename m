From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxyrest: init at master
Date: Tue, 22 Sep 2020 14:29:34 +0000
Message-ID: <98449.rc492781338@nixpkgs.nixlore.dev>
In-Reply-To: <98449.patch.0aa18f3853ba@nixpkgs.nixlore.dev>
References: <98449@nixpkgs.nixlore.dev> <98449.patch.0aa18f3853ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98449#discussion_r492781338
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/doxyrest/default.nix b/pkgs/development/tools/documentation/doxyrest/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchgit {
> +    url = "https://github.com/vovkos/doxyrest_b";
> +    rev = "3500bc0101c5ebe4921d8cca49b42e209e761971";
> +    sha256 = "1h1r0g9yklgf2f8qv4dw0lnsldpcr5rch14q934fvxqbpjh9b7fn";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ expat lua5 ragelDev which cmake ];

What does expat and lua5 are used for? I'm asking because I'm rather sure they belong to `buildInputs`.
