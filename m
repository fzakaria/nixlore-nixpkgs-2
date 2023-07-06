From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 13:07:07 +0000
Message-ID: <241741.rc1254411490@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.c23473b24b84@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.c23473b24b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254411490
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/colorstorm/default.nix b/pkgs/applications/misc/colorstorm/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +      rev = "3a05f395da5e72d0d041268cd532ebd22e949cf6";
> +      sha256 = "sha256-4vrPoYIdfnoTCu6AiM355P8x0pI9P3V76bDMTRhJEv8=";
> +    };
> +
> +  meta = with lib; {
> +    description = "A color theme generator for editors and terminal emulators";
> +    homepage = "https://github.com/benbusby/colorstorm";
> +    license = licenses.mit;

```suggestion
    license = lib.licenses.mit;
```
