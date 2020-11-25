From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: enable sixel support
Date: Wed, 25 Nov 2020 13:43:10 +0000
Message-ID: <104865.rc530382739@nixpkgs.nixlore.dev>
In-Reply-To: <104865.patch.9c2351cf2777@nixpkgs.nixlore.dev>
References: <104865@nixpkgs.nixlore.dev> <104865.patch.9c2351cf2777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104865#discussion_r530382739
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -45,6 +45,7 @@
>  , swiftSupport       ? false,          swift         ? null
>  , theoraSupport      ? true,           libtheora     ? null
>  , vaapiSupport       ? stdenv.isLinux, libva         ? null
> +, sixelSupport       ? true,           libsixel      ? null

```suggestion
, sixelSupport       ? false,           libsixel      ? null
```

False by default is more manageable.
