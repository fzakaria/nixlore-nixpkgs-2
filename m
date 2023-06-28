From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamback: init at 0.3.6
Date: Wed, 28 Jun 2023 21:42:01 +0000
Message-ID: <231659.rc1245799603@nixpkgs.nixlore.dev>
In-Reply-To: <231659.patch.906c716d22a1@nixpkgs.nixlore.dev>
References: <231659@nixpkgs.nixlore.dev> <231659.patch.906c716d22a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231659#discussion_r1245799603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/steamback/default.nix b/pkgs/tools/games/steamback/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    "platformdirs"
> +    "Pillow"
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    $out/bin/${pname} --help

Thats not cross friendly and I think we have some helper function for this
