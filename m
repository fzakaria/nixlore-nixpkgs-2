From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fornalder: init at unstable-2022-07-23
Date: Tue, 26 Jul 2022 15:53:09 +0000
Message-ID: <182887.rc930137697@nixpkgs.nixlore.dev>
In-Reply-To: <182887.patch.65f8c8db56a3@nixpkgs.nixlore.dev>
References: <182887@nixpkgs.nixlore.dev> <182887.patch.65f8c8db56a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182887#discussion_r930137697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/fornalder/default.nix b/pkgs/applications/version-management/fornalder/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Visualize long-term trends in collections of Git repositories";
> +    homepage = "https://github.com/hpjansson/fornalder";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ astro ];
> +    platforms = platforms.unix;

```suggestion
```
