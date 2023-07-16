From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filen-desktop: init at 2.0.22
Date: Sun, 16 Jul 2023 11:58:50 +0000
Message-ID: <243693.rc1264670305@nixpkgs.nixlore.dev>
In-Reply-To: <243693.patch.3b4e3ca5de55@nixpkgs.nixlore.dev>
References: <243693@nixpkgs.nixlore.dev> <243693.patch.3b4e3ca5de55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243693#discussion_r1264670305
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/filen-desktop/default.nix b/pkgs/applications/misc/filen-desktop/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    changelog = "https://github.com/FilenCloudDienste/filen-desktop/releases/tag/v${version}";
> +    maintainers = with lib.maintainers; [ taj-ny ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
> +  };
> +in
> +if stdenv.isDarwin
> +then darwin
> +else linux

```suggestion
if stdenv.isDarwin then darwin else linux
```
