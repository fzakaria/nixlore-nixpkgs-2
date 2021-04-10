From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtransmission: init at 3.00
Date: Sat, 10 Apr 2021 14:48:11 +0000
Message-ID: <118998.rc611053731@nixpkgs.nixlore.dev>
In-Reply-To: <118998.patch.0666544982f4@nixpkgs.nixlore.dev>
References: <118998@nixpkgs.nixlore.dev> <118998.patch.0666544982f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118998#discussion_r611053731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtransmission/default.nix b/pkgs/development/libraries/libtransmission/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +      "-DENABLE_MAC=OFF" # requires xcodebuild
> +      "-DENABLE_DAEMON=OFF"
> +      "-DENABLE_CLI=OFF"
> +      "-DINSTALL_LIB=ON"
> +    ];
> +
> +  nativeBuildInputs = [
> +    pkgconfig

```suggestion
    pkg-config
```
