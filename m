From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Easyeffects not starting on PlasmaWayland
Date: Sun, 16 Jan 2022 23:19:25 +0000
Message-ID: <155276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155276
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
; G_MESSAGES_DEBUG=all easyeffects
def-matcher: command not found
(process:11848): easyeffects-DEBUG: 23:00:43.974: main: locale directory: /nix/store/z1798whl0fyay0c3b0ssnmf40xzbg2a9-easyeffects-6.1.3/share/locale
(process:11848): Gdk-DEBUG: 23:00:43.995: Compositor prefers decoration mode 'server'
(easyeffects:11848): GLib-GIO-DEBUG: 23:00:43.997: _g_io_module_get_default: Found default implementation dconf (DConfSettingsBackend) for ‘gsettings-backend’
(easyeffects:11848): dconf-DEBUG: 23:00:43.997: watch_fast: "/com/github/wwmm/easyeffects/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.997: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.997: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.997: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/autogain/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.997: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/autogain/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.997: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/bassenhancer/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/bassenhancer/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/bassloudness/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/bassloudness/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/compressor/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/compressor/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/convolver/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/convolver/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/crossfeed/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/crossfeed/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/crystalizer/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/crystalizer/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/deesser/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streaminputs/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/deesser/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streaminputs/autogain/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/delay/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/autogain/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/delay/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streaminputs/bassenhancer/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/echocanceller/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/bassenhancer/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/echocanceller/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streaminputs/bassloudness/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/equalizer/leftchannel/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/bassloudness/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streaminputs/compressor/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/equalizer/rightchannel/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/compressor/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/equalizer/leftchannel/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streaminputs/convolver/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/equalizer/rightchannel/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/convolver/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/equalizer/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streaminputs/crossfeed/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/equalizer/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/exciter/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/exciter/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/filter/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/filter/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/gate/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/gate/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/limiter/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/limiter/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/loudness/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/loudness/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/maximizer/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/maximizer/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/multibandcompressor/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/crossfeed/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/multibandcompressor/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streaminputs/crystalizer/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/multibandgate/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/crystalizer/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/multibandgate/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streaminputs/deesser/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/pitch/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.998: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/deesser/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/pitch/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streaminputs/delay/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/reverb/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/delay/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/reverb/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streaminputs/echocanceller/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/rnnoise/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/echocanceller/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/rnnoise/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streaminputs/equalizer/leftchannel/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streaminputs/equalizer/rightchannel/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_fast: "/com/github/wwmm/easyeffects/streaminputs/stereotools/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/equalizer/leftchannel/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_fast: "/com/github/wwmm/easyeffects/streamoutputs/stereotools/" (establishing: 0, active: 0)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/equalizer/rightchannel/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streaminputs/equalizer/" (establishing: 1)
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system input presets directory: "/etc/easyeffects/input"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system input presets directory: "/etc/profiles/per-user/me/etc/xdg/easyeffects/input"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system input presets directory: "/etc/xdg/easyeffects/input"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system input presets directory: "/home/me/.config/kdedefaults/easyeffects/input"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system input presets directory: "/home/me/.local/share/flatpak/exports/etc/xdg/easyeffects/input"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system input presets directory: "/home/me/.nix-profile/etc/xdg/easyeffects/input"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system input presets directory: "/nix/store/6a7y80z413d14lbj140lr6bmxzqgyl3a-kservice-5.87.0-bin/etc/xdg/easyeffects/input"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system input presets directory: "/nix/store/dmfkma5jx3hxndp4dypys3nzqq11szpb-plasma-workspace-5.23.3/etc/xdg/easyeffects/input"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system input presets directory: "/nix/store/hi00pi4pssm9896ssi1y65jc2bwdy21x-baloo-5.87.0/etc/xdg/easyeffects/input"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system input presets directory: "/nix/store/l0dsjvhh5yqw4n9d5va85qy77grj6fc7-kio-5.87.0/etc/xdg/easyeffects/input"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system input presets directory: "/nix/store/pfav1nji2i1s4l61d6zyxb25rc167v38-kxmlgui-5.87.0-bin/etc/xdg/easyeffects/input"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system input presets directory: "/nix/store/r22lhn5k8n3nd5ppba6bagcgibpzw3lg-kdelibs4support-5.87.0/etc/xdg/easyeffects/input"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system input presets directory: "/nix/var/nix/profiles/default/etc/xdg/easyeffects/input"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system input presets directory: "/run/current-system/sw/etc/xdg/easyeffects/input"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system input presets directory: "/var/lib/flatpak/exports/etc/xdg/easyeffects/input"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system output presets directory: "/etc/easyeffects/output"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system output presets directory: "/etc/profiles/per-user/me/etc/xdg/easyeffects/output"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system output presets directory: "/etc/xdg/easyeffects/output"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system output presets directory: "/home/me/.config/kdedefaults/easyeffects/output"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system output presets directory: "/home/me/.local/share/flatpak/exports/etc/xdg/easyeffects/output"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system output presets directory: "/home/me/.nix-profile/etc/xdg/easyeffects/output"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system output presets directory: "/nix/store/6a7y80z413d14lbj140lr6bmxzqgyl3a-kservice-5.87.0-bin/etc/xdg/easyeffects/output"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system output presets directory: "/nix/store/dmfkma5jx3hxndp4dypys3nzqq11szpb-plasma-workspace-5.23.3/etc/xdg/easyeffects/output"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system output presets directory: "/nix/store/hi00pi4pssm9896ssi1y65jc2bwdy21x-baloo-5.87.0/etc/xdg/easyeffects/output"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system output presets directory: "/nix/store/l0dsjvhh5yqw4n9d5va85qy77grj6fc7-kio-5.87.0/etc/xdg/easyeffects/output"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system output presets directory: "/nix/store/pfav1nji2i1s4l61d6zyxb25rc167v38-kxmlgui-5.87.0-bin/etc/xdg/easyeffects/output"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system output presets directory: "/nix/store/r22lhn5k8n3nd5ppba6bagcgibpzw3lg-kdelibs4support-5.87.0/etc/xdg/easyeffects/output"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system output presets directory: "/nix/var/nix/profiles/default/etc/xdg/easyeffects/output"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system output presets directory: "/run/current-system/sw/etc/xdg/easyeffects/output"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: system output presets directory: "/var/lib/flatpak/exports/etc/xdg/easyeffects/output"; 
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: user presets directory already exists: /home/me/.config/easyeffects/
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: user presets directory already exists: /home/me/.config/easyeffects/input
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: user presets directory already exists: /home/me/.config/easyeffects/output
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: user presets directory already exists: /home/me/.config/easyeffects/autoload/input
(easyeffects:11848): easyeffects-DEBUG: 23:00:43.999: presets_manager: user presets directory already exists: /home/me/.config/easyeffects/autoload/output
(easyeffects:11848): GLib-GIO-DEBUG: 23:00:43.999: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/equalizer/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streaminputs/exciter/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/exciter/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streaminputs/filter/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/filter/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streaminputs/gate/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/gate/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streaminputs/limiter/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/limiter/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:43.999: watch_established: "/com/github/wwmm/easyeffects/streaminputs/loudness/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:44.000: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/loudness/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:44.000: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/maximizer/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:44.000: watch_established: "/com/github/wwmm/easyeffects/streaminputs/maximizer/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:44.000: watch_established: "/com/github/wwmm/easyeffects/streaminputs/multibandcompressor/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:44.000: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/multibandcompressor/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:44.000: watch_established: "/com/github/wwmm/easyeffects/streaminputs/multibandgate/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:44.000: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/multibandgate/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:44.000: watch_established: "/com/github/wwmm/easyeffects/streaminputs/pitch/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:44.000: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/pitch/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:44.000: watch_established: "/com/github/wwmm/easyeffects/streaminputs/reverb/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:44.000: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/reverb/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:44.000: watch_established: "/com/github/wwmm/easyeffects/streaminputs/rnnoise/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:44.000: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/rnnoise/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:44.000: watch_established: "/com/github/wwmm/easyeffects/streaminputs/stereotools/" (establishing: 1)
(easyeffects:11848): dconf-DEBUG: 23:00:44.000: watch_established: "/com/github/wwmm/easyeffects/streamoutputs/stereotools/" (establishing: 1)
Failed to register: Timeout was reached
(easyeffects:11848): dconf-DEBUG: 23:01:09.025: sync
(easyeffects:11848): easyeffects-DEBUG: 23:01:09.025: application:  destroyed
(easyeffects:11848): easyeffects-DEBUG: 23:01:09.026: presets_manager: destroyed
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/stereotools/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/stereotools/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/rnnoise/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/rnnoise/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/reverb/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/reverb/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/pitch/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/pitch/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/multibandgate/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/multibandgate/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/multibandcompressor/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/multibandcompressor/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/maximizer/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/maximizer/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/loudness/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/loudness/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/limiter/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/limiter/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/gate/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/gate/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/filter/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/filter/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/exciter/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/exciter/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/equalizer/rightchannel/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/equalizer/leftchannel/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/equalizer/rightchannel/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/equalizer/leftchannel/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/equalizer/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/equalizer/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/echocanceller/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/echocanceller/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/delay/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/delay/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/deesser/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/deesser/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/crystalizer/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/crystalizer/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/crossfeed/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/crossfeed/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/convolver/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/convolver/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.026: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/compressor/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.027: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/compressor/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.027: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/bassloudness/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.027: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/bassloudness/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.027: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/bassenhancer/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.027: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/bassenhancer/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.027: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/autogain/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.027: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/autogain/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.027: unwatch_fast: "/com/github/wwmm/easyeffects/streaminputs/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.027: unwatch_fast: "/com/github/wwmm/easyeffects/streamoutputs/" (active: 1, establishing: 0)
(easyeffects:11848): dconf-DEBUG: 23:01:09.027: unwatch_fast: "/com/github/wwmm/easyeffects/" (active: 1, establishing: 0)
```
No window get displayed and it exits with code 1.

Also note that it exits even with the ` 

### Expected behavior
EasyEffects runs and  shows its window


### Additional context
Maybe related to https://github.com/NixOS/nixpkgs/issues/152914

### Notify maintainers
@NixOS/gnome 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.4, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/store/3c249himjn7sh3cwnapmh5qgrnmd42xg-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155276
