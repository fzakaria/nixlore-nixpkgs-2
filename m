From: "akaihola" <akaihola@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire 0.3.42 causing issues with Jabra Headset Microphone
Date: Tue, 29 Mar 2022 07:44:00 +0000
Message-ID: <165300.c1081537706@nixpkgs.nixlore.dev>
In-Reply-To: <165300@nixpkgs.nixlore.dev>
References: <165300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165300#issuecomment-1081537706
X-GitHub-Login: akaihola
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem with a Jabra Speak 710. But I sometimes can get the microphone it to work (**edit: maybe not? see comment below**) by

1) running
```bash
$ systemctl --user restart pipewire pipewire-pulse
```

2) detaching and recommecting the Jabra (possibly to a different USB socket)

3) restarting my conferencing software

I haven't repeated the steps enough to tell which ones are really significant in getting it to work though.

### My metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.15, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-hardware, nixos-21.11.336589.2c66a7a6e03, musnix"`
 - channels(akaihola): `"home-manager-21.11, nixpkgs-unstable-22.05pre339739.1dd151f0c0c"`
 - channels(tozi): `"home-manager-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
