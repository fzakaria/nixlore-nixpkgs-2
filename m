From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Noise repellent : 0.1.5 -> 0.2.1
Date: Mon, 25 Apr 2022 23:56:42 +0000
Message-ID: <170316.rc858111286@nixpkgs.nixlore.dev>
In-Reply-To: <170316.patch.4dffa42ec568@nixpkgs.nixlore.dev>
References: <170316@nixpkgs.nixlore.dev> <170316.patch.4dffa42ec568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170316#discussion_r858111286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/libspecbleach/default.nix b/pkgs/development/libraries/audio/libspecbleach/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "C library for audio noise reduction";
> +    homepage    = "https://github.com/lucianodato/libspecbleach";
> +    license     = licenses.lgpl2;
> +    maintainers = [ maintainers.magnetophon ];
> +    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" "i686-darwin"  ];

Does that really not support aarch64?

```suggestion
    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" "i686-darwin" ];
```
