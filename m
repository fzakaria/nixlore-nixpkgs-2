From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hqplayer: init
Date: Thu, 10 Jun 2021 18:58:35 +0000
Message-ID: <126451.rc649445493@nixpkgs.nixlore.dev>
In-Reply-To: <126451.patch.0bab4db5e2f1@nixpkgs.nixlore.dev>
References: <126451@nixpkgs.nixlore.dev> <126451.patch.0bab4db5e2f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126451#discussion_r649445493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hqplayer-desktop/default.nix b/pkgs/applications/audio/hqplayer-desktop/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  unpackPhase = ''
> +    ${rpmextract}/bin/rpmextract $src
> +  '';
> +
> +  nativeBuildInputs = [ autoPatchelfHook rpmextract ];
> +
> +  buildInputs = [
> +    alsaLib

```suggestion
    alsa-lib
```
