From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Wed, 20 Apr 2022 05:57:54 +0000
Message-ID: <165484.rc853752034@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc849317491@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc849317491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r853752034
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrevolve/default.nix b/pkgs/development/python-modules/pyrevolve/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  nativeBuildInputs = [ versioneer cython ];
> +  propagatedBuildInputs = [ contexttimer ];
> +
> +  checkInputs = [ pytest numpy ];
> +  checkPhase = ''
> +    pytest
> +  '';

Maybe nice to note that above the checkPhase to make it clearer why it's done like this.
