From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtg-tools: init at 3.12.1
Date: Mon, 01 Apr 2024 15:10:12 +0000
Message-ID: <230394.rc1546429201@nixpkgs.nixlore.dev>
In-Reply-To: <230394.patch.7629ea877f83@nixpkgs.nixlore.dev>
References: <230394@nixpkgs.nixlore.dev> <230394.patch.7629ea877f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230394#discussion_r1546429201
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtg-tools/package.nix b/pkgs/by-name/rt/rtg-tools/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    ant
> +    jdk
> +    git
> +    unzip
> +  ];
> +
> +  buildPhase = ''
> +    ant rtg-tools.jar

```suggestion
    ant rtg-tools.jar
    runHook postBuild
```
