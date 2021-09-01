From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktile: init at 0.0.10
Date: Wed, 01 Sep 2021 08:20:13 +0000
Message-ID: <136326.rc699990109@nixpkgs.nixlore.dev>
In-Reply-To: <136326.patch.dead56b7f1d9@nixpkgs.nixlore.dev>
References: <136326@nixpkgs.nixlore.dev> <136326.patch.dead56b7f1d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136326#discussion_r699990109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/darktile/default.nix b/pkgs/applications/terminal-emulators/darktile/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "liamg";
> +    repo = "darktile";
> +    rev = "v${version}";
> +    sha256 = "0pdj4yv3qrq56gb67p85ara3g8qrzw5ha787bl2ls4vcx85q7303";
> +  };
> +
> +  buildInputs = deps;

```suggestion
  nativeBuildInputs = [ go pkg-config ];

  buildInputs = [
    libX11
    libXcursor
    libXrandr
    libXinerama
    libXi
    libXext
    libXxf86vm
    libGL
  ];
```
