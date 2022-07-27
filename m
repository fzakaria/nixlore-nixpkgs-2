From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciftilib: init at 1.6.0
Date: Wed, 27 Jul 2022 03:41:57 +0000
Message-ID: <183005.rc930589385@nixpkgs.nixlore.dev>
In-Reply-To: <183005.rc930586048@nixpkgs.nixlore.dev>
References: <183005@nixpkgs.nixlore.dev> <183005.rc930586048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183005#discussion_r930589385
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/ciftilib/default.nix b/pkgs/development/libraries/science/biology/ciftilib/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  buildInputs = [ libxmlxx zlib ];
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    runHook preCheck
> +    ctest -E 'big|datatype-md5'
> +    runHook postCheck
> +  '';

Done.
