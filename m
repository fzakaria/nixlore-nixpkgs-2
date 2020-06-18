From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caster-soundboard: init at unstable-2019-9-28
Date: Thu, 18 Jun 2020 00:29:42 +0000
Message-ID: <89714.rc441903876@nixpkgs.nixlore.dev>
In-Reply-To: <89714.patch.16cb4fe39ad2@nixpkgs.nixlore.dev>
References: <89714@nixpkgs.nixlore.dev> <89714.patch.16cb4fe39ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89714#discussion_r441903876
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/caster-soundboard/default.nix b/pkgs/applications/audio/caster-soundboard/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "unstable-2019-9-28";
> +  src = fetchFromGitHub {
> +    owner = "JupiterBroadcasting";
> +    repo = "CasterSoundboard";
> +    rev = "1a84315b3a3d4bdca1a4b784bd19460637f44438";
> +    sha256 = "1npjcxw304hv8ihwv13cslbn2rcd6iqnknyqz94rdi496d1kfwv1";
> +  };
> +  sourceRoot = "source/CasterSoundboard";

```suggestion

  sourceRoot = "source/CasterSoundboard";
```

a newline
