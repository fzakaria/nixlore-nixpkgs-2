From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: init at 0.2.0
Date: Wed, 12 Jul 2023 01:57:13 +0000
Message-ID: <219005.rc1260470055@nixpkgs.nixlore.dev>
In-Reply-To: <219005.patch.00bb7e7c4d4b@nixpkgs.nixlore.dev>
References: <219005@nixpkgs.nixlore.dev> <219005.patch.00bb7e7c4d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219005#discussion_r1260470055
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/feishin/default.nix b/pkgs/applications/audio/feishin/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    exec = "feishin %u";
> +    categories = [ "Audio" ];
> +    mimeTypes = [ "x-scheme-handler/feishin" ];
> +  };
> +
> +  linux = stdenv.mkDerivation {
> +    inherit appname pname version src desktopItem icon;
> +    meta = meta // { platforms = [ "x86_64-linux" "aarch64-linux" ]; };

```suggestion
    meta = meta // { platforms = [ "x86_64-linux" ]; };
```
