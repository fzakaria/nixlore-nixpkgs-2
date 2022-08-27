From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Sat, 27 Aug 2022 18:09:03 +0000
Message-ID: <188273.rc956608783@nixpkgs.nixlore.dev>
In-Reply-To: <188273.rc956607441@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev> <188273.rc956607441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#discussion_r956608783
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

Oh god, that logic is even more perverted than I expected. I guess I'll just drop the note, and leave the config as it is and where it is if `settings` are specified. 
![image](https://user-images.githubusercontent.com/6453661/187042724-9823474e-1fed-4637-9649-1c7fd28ebaf2.png)
So if `settings` set, I can't change neither `configPath` nor `defaultConfig`.
