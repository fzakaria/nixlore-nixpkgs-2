From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: init at 0.3.3
Date: Sat, 14 Oct 2023 10:17:49 +0000
Message-ID: <261006.rc1359294106@nixpkgs.nixlore.dev>
In-Reply-To: <261006.patch.a26baa1954d3@nixpkgs.nixlore.dev>
References: <261006@nixpkgs.nixlore.dev> <261006.patch.a26baa1954d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261006#discussion_r1359294106
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "An alternate client for Discord with Vencord built-in";
> +    homepage = "https://github.com/Vencord/Vesktop";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ vgskye ];

I would like to co-maintain this package :O

```suggestion
    maintainers = with maintainers; [ Scrumplex vgskye ];
```
