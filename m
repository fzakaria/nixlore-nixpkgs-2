From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Thu, 18 May 2023 21:16:11 +0000
Message-ID: <231548.rc1198311817@nixpkgs.nixlore.dev>
In-Reply-To: <231548.patch.f56547c565a4@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev> <231548.patch.f56547c565a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#discussion_r1198311817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/broadbean/default.nix b/pkgs/development/python-modules/broadbean/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    homepage = "https://qcodes.github.io/broadbean";
> +    description = "A library for making pulses that can be leveraged with QCoDeS";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

This must be set
