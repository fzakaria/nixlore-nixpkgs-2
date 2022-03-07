From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] QtRvSim: init at 0.9.1
Date: Mon, 07 Mar 2022 14:35:11 +0000
Message-ID: <163128.rc820763263@nixpkgs.nixlore.dev>
In-Reply-To: <163128.patch.998540aa8db8@nixpkgs.nixlore.dev>
References: <163128@nixpkgs.nixlore.dev> <163128.patch.998540aa8db8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163128#discussion_r820763263
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/computer-architecture/qtrvsim/default.nix b/pkgs/applications/science/computer-architecture/qtrvsim/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    };
> +    nativeBuildInputs = [ cmake wrapQtAppsHook ];
> +    buildInputs = [ qtbase ];
> +    meta = with lib; {
> +        description = "RISC-V CPU simulator for education purposes";
> +        longDescription = ''
> +          RISC-V CPU simulator for education purposes with pipeline and cache visualization.
> +          Developed at FEE CTU for computer architecturs classes.

```suggestion
          Developed at FEE CTU for computer architecture classes.
```
