From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python310Packages.fvcore: init at 0.1.5
Date: Thu, 09 Feb 2023 14:32:25 +0000
Message-ID: <215116.rc1101543983@nixpkgs.nixlore.dev>
In-Reply-To: <215116@nixpkgs.nixlore.dev>
References: <215116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215116#discussion_r1101543983
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fvcore/default.nix b/pkgs/development/python-modules/fvcore/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    "fvcore.nn"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Collection of common code that's shared among different research projects in FAIR computer vision team.";
> +    homepage = "https://github.com/facebookresearch/fvcore";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ swaddle ];

Please add yourself to the list of maintainers in the file `maintainers/maintainer-list.nix`. There are informative comments on how to do so at the start of the file.
