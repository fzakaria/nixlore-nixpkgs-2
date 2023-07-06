From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 13:08:26 +0000
Message-ID: <241741.rc1254412930@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.c23473b24b84@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.c23473b24b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254412930
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/colorstorm/default.nix b/pkgs/applications/misc/colorstorm/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +      sha256 = "sha256-4vrPoYIdfnoTCu6AiM355P8x0pI9P3V76bDMTRhJEv8=";
> +    };
> +
> +  meta = with lib; {
> +    description = "A color theme generator for editors and terminal emulators";
> +    homepage = "https://github.com/benbusby/colorstorm";
> +    license = licenses.mit;
> +  };

```suggestion
    maintainers = with lib.maintainers; [ ];
  };
```

A placeholder if anyone wants to keep this in the future.
