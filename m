From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openturns: init at 1.19
Date: Thu, 01 Sep 2022 01:09:52 +0000
Message-ID: <188345.rc960137584@nixpkgs.nixlore.dev>
In-Reply-To: <188345.patch.29608b72419d@nixpkgs.nixlore.dev>
References: <188345@nixpkgs.nixlore.dev> <188345.patch.29608b72419d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188345#discussion_r960137584
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openturns/default.nix b/pkgs/development/libraries/openturns/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  checkTarget = lib.concatStringsSep " " [
> +    "tests"
> +    "check"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Multivariate probabilistic modeling and uncertainty treatment library";
> +    license = with licenses; [lgpl3 gpl3];

```suggestion
    license = with licenses; [ lgpl3 gpl3 ];
```
