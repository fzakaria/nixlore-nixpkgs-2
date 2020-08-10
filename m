From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcsxcad: init at 0.6.2
Date: Mon, 10 Aug 2020 18:38:38 +0000
Message-ID: <95100.rc468102175@nixpkgs.nixlore.dev>
In-Reply-To: <95100.patch.9906a3b65d40@nixpkgs.nixlore.dev>
References: <95100@nixpkgs.nixlore.dev> <95100.patch.9906a3b65d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95100#discussion_r468102175
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/qcsxcad/default.nix b/pkgs/applications/science/electronics/qcsxcad/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = "QCSXCAD";
> +    rev = "v${version}";
> +    sha256 = "1l77xr1skf9rrd0pwdw0wcz8a3qzwnn9vz7613j2w5xwakagiglj";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    qt5.wrapQtAppsHook

```suggestion
    wrapQtAppsHook
```
