From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg23: add variant for beta 2.3.3
Date: Fri, 05 Nov 2021 14:26:36 +0000
Message-ID: <121083.rc743707888@nixpkgs.nixlore.dev>
In-Reply-To: <121083.rc704337008@nixpkgs.nixlore.dev>
References: <121083@nixpkgs.nixlore.dev> <121083.rc704337008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121083#discussion_r743707888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/23.nix b/pkgs/tools/security/gnupg/23.nix
> @@ -0,0 +1,104 @@
> [...]
> +    done
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    homepage = "https://gnupg.org";
> +    description = "Modern (2.1) release of the GNU Privacy Guard, a GPL OpenPGP implementation";

```suggestion
    description = "Modern release of the GNU Privacy Guard, a GPL OpenPGP implementation";
```
