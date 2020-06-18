From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caster-soundboard: init at unstable-2019-9-28
Date: Thu, 18 Jun 2020 00:28:49 +0000
Message-ID: <89714.rc441903680@nixpkgs.nixlore.dev>
In-Reply-To: <89714.patch.16cb4fe39ad2@nixpkgs.nixlore.dev>
References: <89714@nixpkgs.nixlore.dev> <89714.patch.16cb4fe39ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89714#discussion_r441903680
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/caster-soundboard/default.nix b/pkgs/applications/audio/caster-soundboard/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    ''--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"''
> +  ];
> +
> +  meta = {
> +    description = "A soundboard for hot-keying and playing back sounds.";
> +    homepage = "https://github.com/JupiterBroadcasting/CasterSoundboard";
> +    maintainers = [ stdenv.lib.maintainers.iqubic ];
> +    license = stdenv.lib.licenses.lgpl3;

```suggestion
    license = licenses.lgpl3;
```
