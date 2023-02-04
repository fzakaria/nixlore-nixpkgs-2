From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] swww: init at 0.7.2
Date: Sat, 04 Feb 2023 14:24:56 +0000
Message-ID: <202280.rc1096543264@nixpkgs.nixlore.dev>
In-Reply-To: <202280.patch.514178918f7f@nixpkgs.nixlore.dev>
References: <202280@nixpkgs.nixlore.dev> <202280.patch.514178918f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202280#discussion_r1096543264
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swww/default.nix b/pkgs/tools/wayland/swww/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +  cargoSha256 = "sha256-ntulNQUQZ42CGvwnnQSMQsr/MDSNY/5/Aq2Ew9QItn8=";
> +  buildInputs = [ lz4 libxkbcommon ];
> +  doCheck = false; # Integration tests do not work in sandbox enviroment
> +  nativeBuildInputs = [ pkg-config ];
> +  meta = with lib; {
> +    description =
> +      "Efficient animated wallpaper daemon for wayland, controlled at runtime";

```suggestion
    description = "Efficient animated wallpaper daemon for wayland, controlled at runtime";
```
