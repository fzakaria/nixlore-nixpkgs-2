From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: introduce roc-toolkit support
Date: Sat, 01 Jan 2022 17:42:34 +0000
Message-ID: <153087.rc777125595@nixpkgs.nixlore.dev>
In-Reply-To: <153087.patch.f053652a8a41@nixpkgs.nixlore.dev>
References: <153087@nixpkgs.nixlore.dev> <153087.patch.f053652a8a41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153087#discussion_r777125595
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openfec/default.nix b/pkgs/development/libraries/openfec/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    cmake
> +  ];
> +
> +  configurePhase = ''
> +    mkdir build
> +    cd build
> +    cmake .. -DDEBUG:STRING=OFF
> +  '';

```suggestion
  cmakeFlags = [ "-DDEBUG:STRING=OFF" ];
```
