From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vsketch: init at 1.0.0-alpha.0
Date: Sat, 06 Aug 2022 00:45:10 +0000
Message-ID: <178901.rc939458654@nixpkgs.nixlore.dev>
In-Reply-To: <178901.patch.db94e0751dc8@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev> <178901.patch.db94e0751dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901#discussion_r939458654
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svgelements/default.nix b/pkgs/development/python-modules/svgelements/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "svgelements";
> +
> +  propagatedBuildInputs = [ numpy scipy ];
> +
> +  checkInputs = [ pytest ];
> +  checkPhase = ''
> +    pytest test
> +  '';

Does [pytestCheckHook](https://nixos.org/manual/nixpkgs/stable/#using-pytestcheckhook) work?
