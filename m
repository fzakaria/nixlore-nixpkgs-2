From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mars-mips: init at 4.5
Date: Sat, 24 Jul 2021 23:04:24 +0000
Message-ID: <131337.rc676054938@nixpkgs.nixlore.dev>
In-Reply-To: <131337.patch.5a81d98c8d05@nixpkgs.nixlore.dev>
References: <131337@nixpkgs.nixlore.dev> <131337.patch.5a81d98c8d05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131337#discussion_r676054938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mars-mips/default.nix b/pkgs/development/tools/mars-mips/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      icon = "mars-mips";
> +      comment = "An IDE for programming in MIPS assembly language";
> +      categories = "Development;IDE;";
> +    })
> +  ];
> +
> +  installPhase = ''
> +    export JAR=$out/share/java/${pname}/${pname}.jar

```suggestion
    runHook preInstall

    export JAR=$out/share/java/${pname}/${pname}.jar
```
