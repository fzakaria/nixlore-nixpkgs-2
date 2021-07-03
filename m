From: "cirno-999" <cirno-999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam-run: ALSA issues / no sound
Date: Sat, 03 Jul 2021 13:43:23 +0000
Message-ID: <118448.c873409884@nixpkgs.nixlore.dev>
In-Reply-To: <118448@nixpkgs.nixlore.dev>
References: <118448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118448#issuecomment-873409884
X-GitHub-Login: cirno-999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there's a convenient `programs.steam.enable = true;` which should bel able to configure everything for you now

Thanks, but I have all that manually configured so I think it's fine ;P (if I'm not mistaken)

Also. After upgrading NixOS today the sound in the game started working! (I switched to pipewire sometime ago, but it wasn't working then, still)

```
$ pipewire --v
pipewire
Compiled with libpipewire 0.3.30
Linked with libpipewire 0.3.30
```

```
[cirno@berlin:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05.1268.21b696caf39 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.05.1268.21b696caf39, unstable-21.11pre292748.6933d068c5d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

I think it's good enough to close the issue, but feel free to ask further if you want.
