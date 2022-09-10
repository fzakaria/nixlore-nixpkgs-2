From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu-beta: fix darwin build
Date: Sat, 10 Sep 2022 18:23:01 +0000
Message-ID: <190373.rc967687021@nixpkgs.nixlore.dev>
In-Reply-To: <190373.patch.e8743bf62d00@nixpkgs.nixlore.dev>
References: <190373@nixpkgs.nixlore.dev> <190373.patch.e8743bf62d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190373#discussion_r967687021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dolphin-emu/master.nix b/pkgs/applications/emulators/dolphin-emu/master.nix
> @@ -1,12 +1,53 @@
> [...]
> +, soundtouch
> +, sfml
> +, xz
> +, writeScript
> +, hidapi
> +, fmt_8
> +, vulkan-loader ? null
> +, libpulseaudio ? null

```suggestion
, vulkan-loader
, libpulseaudio
```
