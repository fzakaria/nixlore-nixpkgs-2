From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxmark3-rrg: Initial commit
Date: Sat, 23 Jan 2021 12:49:03 +0000
Message-ID: <110575.rc563149181@nixpkgs.nixlore.dev>
In-Reply-To: <110575.patch.d935afe65583@nixpkgs.nixlore.dev>
References: <110575@nixpkgs.nixlore.dev> <110575.patch.d935afe65583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110575#discussion_r563149181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/proxmark3/proxmark3-rrg.nix b/pkgs/tools/security/proxmark3/proxmark3-rrg.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "13xrhvrsm73rfgqpgca6a37c3jixdkxvfggmacnnx5fdfb393bfx";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig gcc-arm-embedded ];
> +  buildInputs = [ readline ]
> +    ++ optional bluetoothSupport bluez5
> +    ++ optional qtSupport qt5.qtbase;

```suggestion
    ++ optional qtSupport qtbase;
```
