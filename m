From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueman: enable polkit by default
Date: Mon, 07 Dec 2026 22:26:34 +0000
Message-ID: <598522.rc4832960918@nixpkgs.nixlore.dev>
In-Reply-To: <598522.patch.94dc2c940727@nixpkgs.nixlore.dev>
References: <598522@nixpkgs.nixlore.dev> <598522.patch.94dc2c940727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598522#discussion_r4832960918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207222634.g6c1ZPqGuydc8qC3ZoX0h_lXEGdBsH7ibsi9AfK4RpQ@z>

> diff --git a/pkgs/by-name/bl/blueman/package.nix b/pkgs/by-name/bl/blueman/package.nix
> @@ -17,7 +17,9 @@
>    wrapGAppsHook3,
>    gobject-introspection,
>    networkmanager,
> +  polkit,
>    withPulseAudio ? stdenv.hostPlatform.isLinux,
> +  withPolkit ? true,
>    libpulseaudio,
>    procps,

```suggestion
  procps,
  withPulseAudio ? stdenv.hostPlatform.isLinux,
  libpulseaudio,
  withPolkit ? true,
  polkit,
```
