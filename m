From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenJDK: expose more versions
Date: Sun, 31 Oct 2021 22:15:21 +0000
Message-ID: <143836.rc739883675@nixpkgs.nixlore.dev>
In-Reply-To: <143836.patch.b96fe51e0887@nixpkgs.nixlore.dev>
References: <143836@nixpkgs.nixlore.dev> <143836.patch.b96fe51e0887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143836#discussion_r739883675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
> @@ -5,8 +5,179 @@ with pkgs;
> [...]
> +      };
> +
> +    openjdk17 = mkOpenjdkLinuxOnly
> +      ../development/compilers/openjdk/17.nix
> +      {
> +        inherit openjdk17-bootstrap;
> +        openjfx = openjfx15;
> +      };

```suggestion
    openjdk17 = mkOpenjdkLinuxOnly ../development/compilers/openjdk/17.nix {
      inherit openjdk17-bootstrap;
      openjfx = openjfx15;
    };
```

Please do that for all entries.
