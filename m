From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: add support for pipewire-jack
Date: Thu, 07 Jul 2022 00:57:16 +0000
Message-ID: <179179.rc915361460@nixpkgs.nixlore.dev>
In-Reply-To: <179179.patch.134c7be40b47@nixpkgs.nixlore.dev>
References: <179179@nixpkgs.nixlore.dev> <179179.patch.134c7be40b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179179#discussion_r915361460
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -11,7 +11,12 @@
> [...]
>  , which
>  
> -, jackSupport ? true, libjack2
> +, libjack2
> +, jackSupport ? true
> +
> +# There are multiple options for the jack library. Another choice is "pipewire.jack".
> +, jackLibrary ? libjack2

```suggestion
, jackLibrary
```

And the comment can be moved to all-packages.nix
