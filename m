From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasview: 4.2.0 -> 5.0.4
Date: Sun, 30 Jan 2022 00:03:22 +0000
Message-ID: <157218.rc795106376@nixpkgs.nixlore.dev>
In-Reply-To: <157218.patch.d65e5ee3f1f4@nixpkgs.nixlore.dev>
References: <157218@nixpkgs.nixlore.dev> <157218.patch.d65e5ee3f1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157218#discussion_r795106376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/sasview/default.nix b/pkgs/applications/science/misc/sasview/default.nix
> @@ -1,70 +1,59 @@
> [...]
> +  ];
> +
> +  checkInputs = with python3.pkgs; [
> +    pytestCheckHook
> +    unittest-xml-reporting
> +  ];
>  
> -  patches = [ ./pyparsing-fix.patch ./local_config.patch ];

Please also delete the patches.
