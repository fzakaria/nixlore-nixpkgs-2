From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartridges: init at 2.0.4
Date: Tue, 11 Jul 2023 15:11:52 +0000
Message-ID: <234486.rc1259888515@nixpkgs.nixlore.dev>
In-Reply-To: <234486.patch.15259fffeb0c@nixpkgs.nixlore.dev>
References: <234486@nixpkgs.nixlore.dev> <234486.patch.15259fffeb0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234486#discussion_r1259888515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cartridges/default.nix b/pkgs/applications/misc/cartridges/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    gobject-introspection
> +    meson
> +    ninja
> +    wrapGAppsHook4
> +  ];
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;

```
Wrapping program '/nix/store/jdcsiq37zamvysni43iym44jjhz1hvqq-cartridges-2.0.4/bin/cartridges'
shrinking RPATHs of ELF executables and libraries in /nix/store/jdcsiq37zamvysni43iym44jjhz1hvqq-cartridges-2.0.4
shrinking /nix/store/jdcsiq37zamvysni43iym44jjhz1hvqq-cartridges-2.0.4/bin/cartridges
checking for references to /build/ in /nix/store/jdcsiq37zamvysni43iym44jjhz1hvqq-cartridges-2.0.4...
patching script interpreter paths in /nix/store/jdcsiq37zamvysni43iym44jjhz1hvqq-cartridges-2.0.4
stripping (with command strip and flags -S -p) in  /nix/store/jdcsiq37zamvysni43iym44jjhz1hvqq-cartridges-2.0.4/bin
building '/nix/store/8df8rdim3j6sq9az9jvlnivsi5ymb0sv-cartridges-2.0.4-test-version.drv'...
cartridges --version returned a non-zero exit code.
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
(process:6): Gdk-WARNING **: 21:43:00.196: No such backend: *
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
(process:6): dconf-CRITICAL **: 21:43:00.200: unable to create directory '/homeless-shelter/.cache/dconf': Permission denied.  dconf will not work properly.
(process:6): dconf-CRITICAL **: 21:43:00.200: unable to create directory '/homeless-shelter/.cache/dconf': Permission denied.  dconf will not work properly.
(process:6): dconf-CRITICAL **: 21:43:00.200: unable to create directory '/homeless-shelter/.cache/dconf': Permission denied.  dconf will not work properly.
(process:6): dconf-CRITICAL **: 21:43:00.200: unable to create directory '/homeless-shelter/.cache/dconf': Permission denied.  dconf will not work properly.
Traceback (most recent call last):
  File "/nix/store/jdcsiq37zamvysni43iym44jjhz1hvqq-cartridges-2.0.4/bin/.cartridges-wrapped", line 58, in <module>
    from src import main
  File "/nix/store/jdcsiq37zamvysni43iym44jjhz1hvqq-cartridges-2.0.4/share/cartridges/src/main.py", line 33, in <module>
    from src import shared
  File "/nix/store/jdcsiq37zamvysni43iym44jjhz1hvqq-cartridges-2.0.4/share/cartridges/src/shared.py", line 47, in <module>
    monitor.get_scale_factor() for monitor in Gdk.Display.get_default().get_monitors()
AttributeError: 'NoneType' object has no attribute 'get_monitors'
error: builder for '/nix/store/8df8rdim3j6sq9az9jvlnivsi5ymb0sv-cartridges-2.0.4-test-version.drv' failed with exit code 1;
```
