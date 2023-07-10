From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vital: init at 1.5.5
Date: Mon, 10 Jul 2023 09:13:52 +0000
Message-ID: <242616.rc1257962539@nixpkgs.nixlore.dev>
In-Reply-To: <242616.patch.886711387b87@nixpkgs.nixlore.dev>
References: <242616@nixpkgs.nixlore.dev> <242616.patch.886711387b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242616#discussion_r1257962539
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vital/default.nix b/pkgs/applications/audio/vital/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  unpackCommand = ''
> +    mkdir -p root
> +    unzip $curSrc root
> +  '';
> +
> +  src = fetchurl {
> +    url = pkg_url version;
> +    sha256 = "sha256-aPPH6EXz16W0SoOt62407yIVA98A55ZPfVofEyolLRM=";

```suggestion
    hash = "sha256-aPPH6EXz16W0SoOt62407yIVA98A55ZPfVofEyolLRM=";
```
