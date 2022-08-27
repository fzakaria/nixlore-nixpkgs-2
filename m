From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Sat, 27 Aug 2022 18:16:08 +0000
Message-ID: <188273.rc956609453@nixpkgs.nixlore.dev>
In-Reply-To: <188273.rc956607441@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev> <188273.rc956607441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#discussion_r956609453
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -168,6 +168,8 @@ Use `configure.packages` instead.
>  
>  - The `diamond` package has been update from 0.8.36 to 2.0.15. See the [upstream release notes](https://github.com/bbuchfink/diamond/releases) for more details.
>  
> +- `services.klipper` will now use `/var/lib/klipper` as its default configuration folder, and will populate `/var/lib/klipper/gcodes` for gcode storage.
> +

gooood, okay

that removes ability to specify initial config with nix options, which is not good
so I am adding `isConfigMutable`, and explicitly naming options — or it will become undecipherable ;D
