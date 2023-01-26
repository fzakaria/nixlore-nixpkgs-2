From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 16:15:11 +0000
Message-ID: <212684.rc1088059222@nixpkgs.nixlore.dev>
In-Reply-To: <212684.rc1087634924@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.rc1087634924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088059222
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/default.nix b/pkgs/tools/nix/nixos-render-docs/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  pytestFlagsArray = [ "-vvrP" "tests/" ];
> +
> +  meta = with lib; {
> +    description = "Renderer for NixOS manual and option docs";
> +    license = licenses.mit;
> +    maintainers = [ ];

That's fair enough.
