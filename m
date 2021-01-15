From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngadmin: init at unstable
Date: Fri, 15 Jan 2021 20:19:58 +0000
Message-ID: <109472.rc558572346@nixpkgs.nixlore.dev>
In-Reply-To: <109472.patch.910b4128f089@nixpkgs.nixlore.dev>
References: <109472@nixpkgs.nixlore.dev> <109472.patch.910b4128f089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109472#discussion_r558572346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ngadmin/default.nix b/pkgs/applications/networking/ngadmin/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  enableParallelBuild = true;
> +
> +  meta = {
> +    description = "Netgear switch (NSDP) administration tool";
> +    homepage = "https://www.netgeek.ovh/wiki/projets:ngadmin";
> +    license = stdenv.lib.licenses.gpl2Only;
> +    maintainers = [ stdenv.lib.maintainers.astro ];
> +  };

```suggestion
  meta = with lib; {
    description = "Netgear switch (NSDP) administration tool";
    homepage = "https://www.netgeek.ovh/wiki/projets:ngadmin";
    license = licenses.gpl2Only;
    maintainers = [ maintainers.astro ];
  };
```
