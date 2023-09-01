From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdoctor: init at 1.0.1
Date: Fri, 01 Sep 2023 13:35:42 +0000
Message-ID: <252621.rc1313038966@nixpkgs.nixlore.dev>
In-Reply-To: <252621.patch.5a92cd60bf39@nixpkgs.nixlore.dev>
References: <252621@nixpkgs.nixlore.dev> <252621.patch.5a92cd60bf39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252621#discussion_r1313038966
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kdoctor/default.nix b/pkgs/development/tools/kdoctor/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    longDescription = ''
> +      KDoctor is a command-line tool that helps to set up the environment for
> +      Kotlin Multiplatform Mobile app development.
> +    '';
> +    homepage = "https://github.com/Kotlin/kdoctor";
> +    license = licenses.asl20;
> +    platforms = platforms.darwin;
> +    maintainers = with maintainers; [ sironheart ];

```suggestion
    mainProgram = "kdoctor";
    maintainers = with maintainers; [ sironheart ];
    platforms = platforms.darwin;
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
