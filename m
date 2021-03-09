From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire crashes - Command "modules" does not exist
Date: Tue, 09 Mar 2021 14:07:14 +0000
Message-ID: <115492.c793944081@nixpkgs.nixlore.dev>
In-Reply-To: <115492@nixpkgs.nixlore.dev>
References: <115492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115492#issuecomment-793944081
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not seem to be related.
I deleted/moved all according symlinks.
What's in the according config:
```
exec = {/nix/store/qp4blzwhg5a0m2inr7522bi3f60n7g3l-pipewire-0.3.21-mediaSession/bin/pipewire-media-session = {args = ""}}
modules = {libpipewire-module-protocol-native = null libpipewire-module-access = {args = {access = {allowed = [/nix/store/qp4blzwhg5a0m2inr7522bi3f60n7g3l-pipewire-0.3.21-mediaSession/bin/pipewire-media-session] force = flatpak rejected = [] restricted = []}}} libpipewire-module-adapter = null libpipewire-module-client-device = null libpipewire-module-client-node = null libpipewire-module-link-factory = null libpipewire-module-metadata = null libpipewire-module-portal = null libpipewire-module-profiler = null libpipewire-module-rtkit = {args = {} flags = ifexists|nofail} libpipewire-module-session-manager = null libpipewire-module-spa-device-factory = null libpipewire-module-spa-node-factory = null}
objects = {}
properties = {link.max-buffers = 16}
spa-libs = {api.alsa.* = alsa/libspa-alsa api.bluez5.* = bluez5/libspa-bluez5 api.jack.* = jack/libspa-jack api.libcamera.* = libcamera/libspa-libcamera api.v4l2.* = v4l2/libspa-v4l2 api.vulkan.* = vulkan/libspa-vulkan audio.convert* = audioconvert/libspa-audioconvert support.* = support/libspa-support}  
```
