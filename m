From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaper: 6.25 -> 6.28
Date: Tue, 18 May 2021 08:57:46 +0000
Message-ID: <118061.rc634183578@nixpkgs.nixlore.dev>
In-Reply-To: <118061.patch.bafeb2034634@nixpkgs.nixlore.dev>
References: <118061@nixpkgs.nixlore.dev> <118061.patch.bafeb2034634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118061#discussion_r634183578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -28,6 +30,8 @@ stdenv.mkDerivation rec {
>      alsaLib
>      stdenv.cc.cc.lib # reaper and libSwell need libstdc++.so.6
>      gtk3
> +    xdg-utils # Required for desktop integration
> +    which

```suggestion
```
