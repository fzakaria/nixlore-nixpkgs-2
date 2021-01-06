From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundmodem: init at 0.20
Date: Wed, 06 Jan 2021 12:45:13 +0000
Message-ID: <108570.rc552572761@nixpkgs.nixlore.dev>
In-Reply-To: <108570.patch.5aef5317f9ab@nixpkgs.nixlore.dev>
References: <108570@nixpkgs.nixlore.dev> <108570.patch.5aef5317f9ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108570#discussion_r552572761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/soundmodem/default.nix b/pkgs/applications/radio/soundmodem/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl, pkgconfig, alsaLib, audiofile, gtk2, libxml2 }:

```suggestion
{ stdenv, fetchurl, pkg-config, alsaLib, audiofile, gtk2, libxml2 }:
```
