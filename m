From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OpenWebRX: init, nixos/openwebrx
Date: Tue, 09 Nov 2021 22:45:38 +0000
Message-ID: <145257.rc746105106@nixpkgs.nixlore.dev>
In-Reply-To: <145257.patch.a3b504854c49@nixpkgs.nixlore.dev>
References: <145257@nixpkgs.nixlore.dev> <145257.patch.a3b504854c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145257#discussion_r746105106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/csdr/default.nix b/pkgs/applications/radio/csdr/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    libsamplerate
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jketterl/csdr";
> +    description = "A simple DSP library and command-line tool for Software Defined Radio";
> +    license = licenses.gpl3Only;
> +    platforms = with platforms; linux ++ darwin;

```suggestion
    platforms = platforms.unix;
```
