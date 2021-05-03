From: "egasimus" <egasimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim fails to build with pynvim-0.4.3
Date: Mon, 03 May 2021 23:01:22 +0000
Message-ID: <121438.c831588302@nixpkgs.nixlore.dev>
In-Reply-To: <121438@nixpkgs.nixlore.dev>
References: <121438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121438#issuecomment-831588302
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@austinbutler Yay! Thanks for the quick response!

...this is what happens, though 😕 Should I try disabling some plugins?

EDIT: Same with all plugins disabled.

```
building the system configuration...
unpacking 'https://github.com/mweinelt/nixpkgs/archive/d603efb0c946d25242954323b9945420f5979f02.tar.gz'...
error: while evaluating the attribute 'activationScript' of the derivation 'nixos-system-machine-01-21.05pre286647.4518794ee53' at /nix/store/jys5qxsqv8hsa7jw2zm2a9nk9qa1zkqb-nixos-21.05pre286647.4518794ee53/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'system.activationScripts.script' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:80:9:
while evaluating 'textClosureMap' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings-with-deps.nix:75:35, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:101:18:
while evaluating 'id' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/trivial.nix:14:5, called from undefined position:
while evaluating the attribute 'text' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:9:5:
while evaluating the attribute 'text' at undefined position:
while evaluating 'g' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:139:72, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:297:20:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:523:9:
while evaluating the option `system.activationScripts.etc.text':
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:555:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:549:9:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:648:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:535:28, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:535:17:
while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix':
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:607:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:536:137:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:390:44:
while evaluating the attribute 'sources' of the derivation 'etc' at /nix/store/jys5qxsqv8hsa7jw2zm2a9nk9qa1zkqb-nixos-21.05pre286647.4518794ee53/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute 'source' at undefined position:
while evaluating 'g' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:139:72, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:297:20:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:523:9:
while evaluating the option `environment.etc.dbus-1.source':
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:555:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:557:17, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:557:12:
while evaluating 'check' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:345:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:557:22:
while evaluating the attribute 'serviceDirectories' of the derivation 'dbus-1' at /nix/store/jys5qxsqv8hsa7jw2zm2a9nk9qa1zkqb-nixos-21.05pre286647.4518794ee53/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:354:14, called from undefined position:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:568:27:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:557:17, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:557:12:
while evaluating 'check' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:345:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:557:22:
while evaluating the attribute 'passAsFile' of the derivation 'system-path' at /nix/store/jys5qxsqv8hsa7jw2zm2a9nk9qa1zkqb-nixos-21.05pre286647.4518794ee53/nixos/pkgs/stdenv/generic/make-derivation.nix:201:11:
while evaluating the attribute 'passAsFile' at /nix/store/jys5qxsqv8hsa7jw2zm2a9nk9qa1zkqb-nixos-21.05pre286647.4518794ee53/nixos/pkgs/build-support/buildenv/default.nix:77:5:
while evaluating the attribute 'environment.systemPackages' at undefined position:
while evaluating 'g' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:139:72, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:297:20:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:523:9:
while evaluating the option `environment.systemPackages':
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:555:5:
while evaluating 'merge' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:353:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:557:59:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:354:35, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:116:29, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:355:21, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:116:32:
while evaluating the attribute 'optionalValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:567:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:549:9:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:648:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:535:28, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:535:17:
while evaluating definitions from `/.nix/tty/vim':
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:607:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:536:137:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:359:38:
while evaluating 'makeOverridable' at /nix/store/jys5qxsqv8hsa7jw2zm2a9nk9qa1zkqb-nixos-21.05pre286647.4518794ee53/nixos/lib/customisation.nix:67:24, called from /nix/store/jys5qxsqv8hsa7jw2zm2a9nk9qa1zkqb-nixos-21.05pre286647.4518794ee53/nixos/pkgs/top-level/all-packages.nix:26616:12:
while evaluating 'legacyWrapper' at /nix/store/jys5qxsqv8hsa7jw2zm2a9nk9qa1zkqb-nixos-21.05pre286647.4518794ee53/nixos/pkgs/applications/editors/neovim/utils.nix:121:27, called from /nix/store/jys5qxsqv8hsa7jw2zm2a9nk9qa1zkqb-nixos-21.05pre286647.4518794ee53/nixos/lib/customisation.nix:69:16:
while evaluating 'makeOverridable' at /nix/store/7hhjr027whsba6zkc6i6b325z8v6vla7-source/lib/customisation.nix:67:24, called from /nix/store/jys5qxsqv8hsa7jw2zm2a9nk9qa1zkqb-nixos-21.05pre286647.4518794ee53/nixos/pkgs/applications/editors/neovim/utils.nix:149:5:
while evaluating 'wrapper' at /nix/store/7hhjr027whsba6zkc6i6b325z8v6vla7-source/pkgs/applications/editors/neovim/wrapper.nix:13:13, called from /nix/store/7hhjr027whsba6zkc6i6b325z8v6vla7-source/lib/customisation.nix:69:16:
Python2 support has been removed from the neovim wrapper, please remove withPython2 and python2Env.
```
