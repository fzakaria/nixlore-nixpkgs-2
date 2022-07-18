From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcptt: init at 2.5.3
Date: Mon, 18 Jul 2022 11:53:40 +0000
Message-ID: <181863.rc923284870@nixpkgs.nixlore.dev>
In-Reply-To: <181863.r1041716753@nixpkgs.nixlore.dev>
References: <181863@nixpkgs.nixlore.dev> <181863.r1041716753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181863#discussion_r923284870
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rcptt/default.nix b/pkgs/applications/editors/rcptt/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    categories = ["Development" "IDE" "Java"];
> +  };
> +
> +  unpackPhase = ''
> +    cp -rp $src/ $out/
> +  '';
> +
> +  installPhase =  with xorg; ''

```suggestion
  installPhase = ''
```

Please also add `preInstsall` and `postInstall` hooks.
