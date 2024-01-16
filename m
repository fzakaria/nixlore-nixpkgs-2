From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exegol: init at 4.3.1
Date: Tue, 16 Jan 2024 01:28:31 +0000
Message-ID: <259785.rc1452839814@nixpkgs.nixlore.dev>
In-Reply-To: <259785.patch.d42c54bbb73b@nixpkgs.nixlore.dev>
References: <259785@nixpkgs.nixlore.dev> <259785.patch.d42c54bbb73b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259785#discussion_r1452839814
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +      hunters, researchers, beginners and advanced users, defenders, from
> +      stylish macOS users and corporate Windows pros to UNIX-like power users.
> +    '';
> +    homepage = "https://github.com/ThePorgs/Exegol";
> +    changelog = "https://github.com/ThePorgs/Exegol/releases/tag/${version}";
> +    license = licenses.gpl3Only;
> +    mainProgram = "exegol";
> +    maintainers = with maintainers; [_0b11stan];

```suggestion
    maintainers = with maintainers; [ _0b11stan ];
```
small formatting nit.
