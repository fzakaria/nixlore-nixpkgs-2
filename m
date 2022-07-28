From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ani-cli: 2.2 -> 3.2
Date: Thu, 28 Jul 2022 20:08:12 +0000
Message-ID: <180037.rc932625778@nixpkgs.nixlore.dev>
In-Reply-To: <180037.patch.732a50c31455@nixpkgs.nixlore.dev>
References: <180037@nixpkgs.nixlore.dev> <180037.patch.732a50c31455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180037#discussion_r932625778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -12,26 +14,29 @@
> [...]
> +    mv ./lib $out/
>  
>      wrapProgram $out/bin/ani-cli \
> -      --prefix PATH : ${lib.makeBinPath [ gnugrep gnused curl openssl mpv aria2 ]}
> +      --prefix PATH : ${lib.makeBinPath [ gnugrep gnused curl openssl mpv aria2 gawk ffmpeg ]}
>  
>      runHook postInstall
> +

```suggestion
```
