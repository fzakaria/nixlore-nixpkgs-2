From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts-patcher: init at v2.1.0
Date: Thu, 27 May 2021 03:01:02 +0000
Message-ID: <124042.rc640254237@nixpkgs.nixlore.dev>
In-Reply-To: <124042.patch.62c44350f3ce@nixpkgs.nixlore.dev>
References: <124042@nixpkgs.nixlore.dev> <124042.patch.62c44350f3ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124042#discussion_r640254237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts-patcher/default.nix b/pkgs/data/fonts/nerdfonts-patcher/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      number of additional glyphs from popular 'iconic fonts' such as Font
> +      Awesome, Devicons, Octicons, and others.
> +    '';
> +    homepage = "https://nerdfonts.com/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [
> +      nomisiv
> +    ];

```suggestion
    maintainers = with maintainers; [ nomisiv ];
```
