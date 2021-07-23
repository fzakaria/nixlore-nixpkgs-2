From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gast: patch 0.5.0 to fix NamedExpr parsing
Date: Fri, 23 Jul 2021 13:41:16 +0000
Message-ID: <131237.rc675573879@nixpkgs.nixlore.dev>
In-Reply-To: <131237.patch.2b871bb8d6ef@nixpkgs.nixlore.dev>
References: <131237@nixpkgs.nixlore.dev> <131237.patch.2b871bb8d6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131237#discussion_r675573879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gast/default.nix b/pkgs/development/python-modules/gast/default.nix
> @@ -1,16 +1,32 @@
> [...]
> +    })
> +  ];
> +  src = fetchFromGitHub {
> +    owner = "serge-sans-paille";
> +    repo = "gast";
> +    rev = version;
> +    sha256 = "0qsg36knv0k2ppzbr5m4w6spxxw7a77lw88y8vjx7m176bajnsbw";
>    };

```suggestion
    sha256 = "0qsg36knv0k2ppzbr5m4w6spxxw7a77lw88y8vjx7m176bajnsbw";
  };

```
