From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Sat, 10 Sep 2022 18:22:05 +0000
Message-ID: <190682.rc967686935@nixpkgs.nixlore.dev>
In-Reply-To: <190682.patch.0650000314d6@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.patch.0650000314d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r967686935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  installTargets = "install-driver install-utils install-headers";
> +
> +  meta = with lib; {
> +    description =
> +      "LDMud is a gamedriver for LPMuds. (LPC compiler, interpreter and runtime environment.)";
> +    homepage = "https://ldmud.eu";
> +    changelog = "https://github.com/${pname}/${pname}/blob/${version}/HISTORY";

```suggestion
    changelog = "https://github.com/ldmud/ldmud/blob/${version}/HISTORY";
```
