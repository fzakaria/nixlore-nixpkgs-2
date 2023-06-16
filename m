From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Fri, 16 Jun 2023 16:12:11 +0000
Message-ID: <231951.rc1232446324@nixpkgs.nixlore.dev>
In-Reply-To: <231951.r1483800805@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.r1483800805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1232446324
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,67 @@
> [...]
> +    sbsigntool
> +  ];
> +
> +  meta = with lib; {
> +    description = "Lanzaboote UEFI tooling for SecureBoot enablement on NixOS systems";
> +    homepage = "https://github.com/nix-community/lanzaboote";
> +    license = licenses.mit;
> +  };

It [seems](https://github.com/nix-community/lanzaboote/blob/v0.3.0/LICENSE) to be GPL3 licensed. Also the executable name is `lzbt`.

```suggestion
    license = licenses.gpl3Only;
    mainProgram = "lzbt";
  };
```
