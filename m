From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flopoco: init at 4.1.3
Date: Sat, 03 Dec 2022 04:25:00 +0000
Message-ID: <200459.rc1038697732@nixpkgs.nixlore.dev>
In-Reply-To: <200459.patch.61c1033a188a@nixpkgs.nixlore.dev>
References: <200459@nixpkgs.nixlore.dev> <200459.patch.61c1033a188a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200459#discussion_r1038697732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/flopoco/default.nix b/pkgs/applications/science/electronics/flopoco/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    installShellCompletion --bash flopoco_autocomplete
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "The FloPoCo arithmetic core generator";
> +    homepage = "http://flopoco.org";

```suggestion
    homepage = "https://flopoco.org/";
```
