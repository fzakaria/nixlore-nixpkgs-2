From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MoniqueMonosynth: init at 2022-05-02
Date: Fri, 27 May 2022 17:02:21 +0000
Message-ID: <174801.rc883791425@nixpkgs.nixlore.dev>
In-Reply-To: <174801.patch.67498d470f62@nixpkgs.nixlore.dev>
References: <174801@nixpkgs.nixlore.dev> <174801.patch.67498d470f62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174801#discussion_r883791425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/MoniqueMonosynth/default.nix b/pkgs/applications/audio/MoniqueMonosynth/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    "-lXinerama"
> +    "-lXrandr"
> +  ]);
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/lib/vst3
> +    mkdir -p $out/lib/lv2

```suggestion
    mkdir -p $out/bin $out/lib/vst3 $out/lib/lv2
```
