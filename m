From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avalonia-ilspy: Init at 7.2-rc
Date: Wed, 20 Jul 2022 11:24:31 +0000
Message-ID: <182196.rc925489036@nixpkgs.nixlore.dev>
In-Reply-To: <182196.patch.41b32f6abae0@nixpkgs.nixlore.dev>
References: <182196@nixpkgs.nixlore.dev> <182196.patch.41b32f6abae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182196#discussion_r925489036
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ilspy/default.nix b/pkgs/applications/misc/ilspy/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +, xorg
> +, libX11
> +, libICE
> +, libSM
> +, icu
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "ILSpy";

```suggestion
  pname = "AvaloniaILSpy";
```

I would put it lower but I'll leave that to you
