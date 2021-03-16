From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] professor: init at 2.3.3
Date: Tue, 16 Mar 2021 15:17:26 +0000
Message-ID: <116487.rc595271001@nixpkgs.nixlore.dev>
In-Reply-To: <116487.rc594949465@nixpkgs.nixlore.dev>
References: <116487@nixpkgs.nixlore.dev> <116487.rc594949465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116487#discussion_r595271001
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iminuit/default.nix b/pkgs/development/python-modules/iminuit/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  propagatedBuildInputs = [ numpy ];
> +
> +  dontUseCmakeConfigure = true;
> +
> +  checkInputs = [ pytestCheckHook ];
> +  dontUseSetuptoolsCheck = true;

Nice
