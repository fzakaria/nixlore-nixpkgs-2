From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] kodi: addon updates
Date: Fri, 25 Nov 2022 21:13:24 +0000
Message-ID: <201836.rc1032687742@nixpkgs.nixlore.dev>
In-Reply-To: <201836.patch.557c527b43b2@nixpkgs.nixlore.dev>
References: <201836@nixpkgs.nixlore.dev> <201836.patch.557c527b43b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201836#discussion_r1032687742
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/joystick/default.nix b/pkgs/applications/video/kodi/addons/joystick/default.nix
> @@ -2,13 +2,13 @@
>  buildKodiBinaryAddon rec {
>    pname = namespace;
>    namespace = "peripheral.joystick";

not sure how to install this one, tried this but complains about package not found:
```
(pkgs.kodi.passthru.withPackages (kodiPkgs: with kodiPkgs; [
      peripheral.joystick
    ]))
```

Edit: figured it out, I was supposed to omit "peripheral." prefix.
It installs fine afterwards.
