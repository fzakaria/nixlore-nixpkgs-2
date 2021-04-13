From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] methane: init at 2.0.1
Date: Tue, 13 Apr 2021 13:33:51 +0000
Message-ID: <118377.rc612451388@nixpkgs.nixlore.dev>
In-Reply-To: <118377.patch.3c2a675b05a0@nixpkgs.nixlore.dev>
References: <118377@nixpkgs.nixlore.dev> <118377.patch.3c2a675b05a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118377#discussion_r612451388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/methane/default.nix b/pkgs/games/methane/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    cp -r resources/* $out/share/methane/.
> +    cp -r docs/* $out/share/docs/.
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/rombust/methane";
> +    description = "A clone of Taito's Bubble Bobble arcade game released for Amiga in 1993 by Apache Software.";

```suggestion
    description = "A clone of Taito's Bubble Bobble arcade game released for Amiga in 1993 by Apache Software";
```
