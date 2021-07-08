From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vk-cli: init at 0.7.6
Date: Thu, 08 Jul 2021 09:52:43 +0000
Message-ID: <128906.rc666045326@nixpkgs.nixlore.dev>
In-Reply-To: <128906.patch.8d20c4874909@nixpkgs.nixlore.dev>
References: <128906@nixpkgs.nixlore.dev> <128906.patch.8d20c4874909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128906#discussion_r666045326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/vk-cli/default.nix b/pkgs/applications/networking/instant-messengers/vk-cli/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  unpackPhase = ''
> +    mkdir -p $TMP/
> +    7z x $src -o$TMP/
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin/
> +    mv $TMP/vk-0.7.6-64-bin vk-cli

```suggestion
    mv $TMP/vk-${version}-64-bin vk-cli
```
