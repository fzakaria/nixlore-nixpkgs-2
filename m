From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynablaster-revenge: Init at unstable-2022-04-15
Date: Sun, 27 Mar 2022 14:40:55 +0000
Message-ID: <165781.rc835917500@nixpkgs.nixlore.dev>
In-Reply-To: <165781.patch.de807a6dc3d6@nixpkgs.nixlore.dev>
References: <165781@nixpkgs.nixlore.dev> <165781.patch.de807a6dc3d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165781#discussion_r835917500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dynablaster-revenge/default.nix b/pkgs/games/dynablaster-revenge/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo   = "dynablaster_revenge";
> +    rev    = "75538ac3f1080fbdf91c58b533e487ceb6eb2aec";
> +    sha256 = "0qpdq8x3sjwgrqrfyfjwsf90rklf3lj0l0x7s8d0ss3yadq110la";
> +  };
> +
> +  postUnpack = ''
> +    export sourceRoot=$sourceRoot/client
> +    '';

```suggestion
  '';
```
