From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Thu, 07 Jan 2021 13:47:54 +0000
Message-ID: <91674.rc553336493@nixpkgs.nixlore.dev>
In-Reply-To: <91674.patch.8deca0d42064@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev> <91674.patch.8deca0d42064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#discussion_r553336493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zynaddsubfx/default.nix b/pkgs/applications/audio/zynaddsubfx/default.nix
> @@ -1,30 +1,118 @@
> [...]
> +, ladspaH ? null
> +, jackSupport ? true
> +, libjack2 ? null
> +, lashSupport ? false
> +, lash ? null
> +, ossSupport ? true
> +, portaudioSupport ? true
> +, portaudio ? null

```suggestion
, alsaSupport ? true
, alsaLib
, dssiSupport ? false
, dssi
, ladspaH
, jackSupport ? true
, libjack2
, lashSupport ? false
, lash
, ossSupport
, portaudioSupport ? true
, portaudio
```
