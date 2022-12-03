From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcb: init at 1.2
Date: Sat, 03 Dec 2022 15:49:48 +0000
Message-ID: <203916.rc1038801469@nixpkgs.nixlore.dev>
In-Reply-To: <203916.patch.d91dd6b8a4a8@nixpkgs.nixlore.dev>
References: <203916@nixpkgs.nixlore.dev> <203916.patch.d91dd6b8a4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203916#discussion_r1038801469
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tcb/default.nix b/pkgs/tools/security/tcb/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      shadowing scheme. The tcb scheme allows many core system utilities (passwd(1) being
> +      the primary example) to operate with little privilege. libnss_tcb is the accompanying
> +      NSS module. libtcb contains code shared by the PAM and NSS modules and is also used
> +      by user management tools on Owl due to our shadow suite patches.
> +    '';
> +    homepage    = "https://www.openwall.com/tcb/";
> +    license     = licenses.bsd3;
> +    platforms   = platforms.linux;

```suggestion
    homepage = "https://www.openwall.com/tcb/";
    license = licenses.bsd3;
    platforms = platforms.linux;
```
