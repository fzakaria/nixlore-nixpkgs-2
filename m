From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-pmos-mobile: init at -pmos-2.2.0
Date: Sat, 01 May 2021 23:36:56 +0000
Message-ID: <121356.rc624581518@nixpkgs.nixlore.dev>
In-Reply-To: <121356.patch.e7694bd1f06c@nixpkgs.nixlore.dev>
References: <121356@nixpkgs.nixlore.dev> <121356.patch.e7694bd1f06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121356#discussion_r624581518
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-pmos-mobile/default.nix b/pkgs/applications/networking/browsers/firefox-pmos-mobile/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +    makeFlags = lib.optional (distroName != null) "DISTRO=${distroName}";
> +
> +    installPhase = ''
> +      mkdir $out
> +      cp out/home.html $out/
> +      cp out/userChrome.css $out/
> +      cp src/policies.json $out/

```suggestion
```
