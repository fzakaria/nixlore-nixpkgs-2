From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taxi: add tests and remove application/backends
Date: Sun, 17 Jul 2022 21:31:48 +0000
Message-ID: <181889.rc922898036@nixpkgs.nixlore.dev>
In-Reply-To: <181889.rc922897284@nixpkgs.nixlore.dev>
References: <181889@nixpkgs.nixlore.dev> <181889.rc922897284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181889#discussion_r922898036
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/taxi/default.nix b/pkgs/development/python-modules/taxi/default.nix
> @@ -1,32 +1,34 @@
> [...]
>  
>    propagatedBuildInputs = [
>      appdirs
>      requests
>      click
>      setuptools
> -  ] ++ backends;
> +  ];

Should I always have a pythonImportCheck when adding python package even when they have tests?
