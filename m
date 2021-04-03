From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 03 Apr 2021 02:30:49 +0000
Message-ID: <113244.rc606602595@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.ecec39ed0835@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.ecec39ed0835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r606602595
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/hg.nix b/nixos/modules/services/misc/sourcehut/hg.nix
> @@ -0,0 +1,178 @@
> [...]
> +
> +    users = {
> +      users = [
> +        {
> +          name = user;
> +          group = user;
> +          # Assuming hg.sr.ht needs this too
> +          shell = "${pkgs.bash}/bin/bash";

```suggestion
          shell = pkgs.bash;
```

See above.
