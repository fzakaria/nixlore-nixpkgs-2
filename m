From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: add support for pipewire-jack
Date: Wed, 06 Jul 2022 02:34:59 +0000
Message-ID: <179179.rc914360472@nixpkgs.nixlore.dev>
In-Reply-To: <179179.patch.134c7be40b47@nixpkgs.nixlore.dev>
References: <179179@nixpkgs.nixlore.dev> <179179.patch.134c7be40b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179179#discussion_r914360472
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -11,7 +11,12 @@
>  , xdg-utils
>  , which
>  
> -, jackSupport ? true, libjack2
> +, libjack2

```suggestion
```

Redundancy.
