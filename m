From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gf: init at unstable-2022-06-22
Date: Fri, 01 Jul 2022 03:51:24 +0000
Message-ID: <179500.rc911593730@nixpkgs.nixlore.dev>
In-Reply-To: <179500.patch.08af75839643@nixpkgs.nixlore.dev>
References: <179500@nixpkgs.nixlore.dev> <179500.patch.08af75839643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179500#discussion_r911593730
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gf/default.nix b/pkgs/development/tools/misc/gf/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p "$out/bin"
> +    cp gf2 "$out/bin/"
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''

```suggestion
  postFixup = ''
```
