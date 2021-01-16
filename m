From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fritzconnection: 1.2.1 -> 1.4.0
Date: Sat, 16 Jan 2021 13:37:33 +0000
Message-ID: <109525.rc558885685@nixpkgs.nixlore.dev>
In-Reply-To: <109525.patch.8f3670754111@nixpkgs.nixlore.dev>
References: <109525@nixpkgs.nixlore.dev> <109525.patch.8f3670754111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109525#discussion_r558885685
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fritzconnection/default.nix b/pkgs/development/python-modules/fritzconnection/default.nix
> @@ -1,33 +1,22 @@
> [...]
>    propagatedBuildInputs = [ requests ];
>  
> -  checkInputs = [ pytest ];
> -
> -  checkPhase = ''
> -    pytest
> -  '';
> +  checkInputs = [ pytestCheckHook ];

:+1:
