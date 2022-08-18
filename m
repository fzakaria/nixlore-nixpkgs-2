From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 18 Aug 2022 15:40:16 +0000
Message-ID: <176557.rc949309938@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc939663737@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc939663737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r949309938
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
> @@ -0,0 +1,255 @@
> [...]
> +          ```
> +        '';
> +      };
> +    };
> +  };
> +
> +  choiceModule = decisionName: extendModules: { name, ... }: {
> +    options = {

Done.
