From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: apply @tildearrow's low latency patch
Date: Fri, 27 Nov 2020 09:09:20 +0000
Message-ID: <101041.rc531469175@nixpkgs.nixlore.dev>
In-Reply-To: <101041.patch.19ae343d6372@nixpkgs.nixlore.dev>
References: <101041@nixpkgs.nixlore.dev> <101041.patch.19ae343d6372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101041#discussion_r531469175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
> @@ -12,7 +12,9 @@
>    kcoreaddons, kcrash, kdeclarative, kdecoration, kglobalaccel, ki18n,
>    kiconthemes, kidletime, kinit, kio, knewstuff, knotifications, kpackage,
>    kscreenlocker, kservice, kwayland, kwidgetsaddons, kwindowsystem, kxmlgui,
> -  plasma-framework, libcap, libdrm, mesa
> +  plasma-framework, libcap, libdrm, mesa,
> +  
> +  lowLatencyPatch ? true, fetchpatch ? null

```suggestion
  lowLatencyPatch ? true, fetchpatch
```

Should we enable this on default? I am not sure. @ttuegel do you have an opinion about this?
