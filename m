From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdenlive segfaults
Date: Tue, 09 Nov 2021 14:26:34 +0000
Message-ID: <145198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145198
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


### Steps To Reproduce
```
$ nix-shell -p kdenlive
$ kdenlive
QXcbIntegration: Cannot create platform OpenGL context, neither GLX nor EGL are enabled
=== /// CANNOT ACCESS SPEECH DICTIONARIES FOLDER
No LADSPA plugins were found!

Check your LADSPA_PATH environment variable.
=================BUILDING PROFILE REPOSITORY

========================
Invalid metadata for  "jack"
Failed to parse "jack"
Invalid metadata for  "audiochannels"
Failed to parse "audiochannels"
Invalid metadata for  "audioconvert"
Failed to parse "audioconvert"
Invalid metadata for  "imageconvert"
Failed to parse "imageconvert"
Invalid metadata for  "glsl.manager"
Failed to parse "glsl.manager"
Invalid metadata for  "movit.convert"
Failed to parse "movit.convert"
Invalid metadata for  "movit.crop"
Failed to parse "movit.crop"
Invalid metadata for  "movit.resample"
Failed to parse "movit.resample"
Invalid metadata for  "movit.resize"
Failed to parse "movit.resize"
Invalid metadata for  "telecide"
Failed to parse "telecide"
Invalid metadata for  "deinterlace"
Failed to parse "deinterlace"
Invalid metadata for  "avcolour_space"
Failed to parse "avcolour_space"
Invalid metadata for  "avcolor_space"
Failed to parse "avcolor_space"
Invalid metadata for  "avdeinterlace"
Failed to parse "avdeinterlace"
Invalid metadata for  "swscale"
Failed to parse "swscale"
Invalid metadata for  "swresample"
Failed to parse "swresample"
Unknown asset "avfilter.acompressor"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/acompressor.xml"
Unknown asset "avfilter.aecho"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/aecho.xml"
Unknown asset "avfilter.agate"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/agate.xml"
Unknown asset "avfilter.atadenoise"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_atadenoise.xml"
Unknown asset "avfilter.bwdif"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_bwdif.xml"
Unknown asset "avfilter.deblock"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_deblock.xml"
Unknown asset "avfilter.dedot"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_dedot.xml"
Unknown asset "avfilter.deflate"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_deflate.xml"
Unknown asset "avfilter.derain"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_derain.xml"
Unknown asset "avfilter.doubleweave"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_doubleweave.xml"
Unknown asset "avfilter.field"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_field.xml"
Unknown asset "avfilter.framestep"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_framestep.xml"
Unknown asset "avfilter.fspp"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_fspp.xml"
Unknown asset "avfilter.graphmonitor"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_graphmonitor.xml"
Unknown asset "avfilter.hqdn3d"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_hqdn3d.xml"
Unknown asset "avfilter.inflate"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_inflate.xml"
Unknown asset "avfilter.lagfun"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_lagfun.xml"
Unknown asset "avfilter.random"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_random.xml"
Unknown asset "avfilter.removegrain"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_removegrain.xml"
Unknown asset "avfilter.separatefields"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_separatefields.xml"
Unknown asset "avfilter.shuffleplanes"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_shuffleplanes.xml"
Unknown asset "avfilter.sr"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_sr.xml"
Unknown asset "avfilter.tmix"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_tmix.xml"
Unknown asset "avfilter.w3fdif"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_w3fdif.xml"
Unknown asset "avfilter.weave"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_weave.xml"
Unknown asset "avfilter.yadif"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/avfilter_yadif.xml"
Unknown asset "frei0r.baltan"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/frei0r_baltan.xml"
Unknown asset "frei0r.bgsubtract0r"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/frei0r_bgsubtract0r.xml"
Unknown asset "frei0r.bigsh0t_eq_mask"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/frei0r_bigsh0t_eq_mask.xml"
Unknown asset "frei0r.bigsh0t_eq_to_rect"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/frei0r_bigsh0t_eq_to_rect.xml"
Unknown asset "frei0r.bigsh0t_hemi_to_eq"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/frei0r_bigsh0t_hemi_to_eq.xml"
Unknown asset "frei0r.bigsh0t_rect_to_eq"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/frei0r_bigsh0t_rect_to_eq.xml"
Unknown asset "frei0r.bigsh0t_stabilize_360"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/frei0r_bigsh0t_stabilize_360.xml"
Unknown asset "frei0r.bigsh0t_transform_360"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/frei0r_bigsh0t_transform_360.xml"
Unknown asset "frei0r.delay0r"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/frei0r_delay0r.xml"
Unknown asset "frei0r.delaygrab"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/frei0r_delaygrab.xml"
Unknown asset "frei0r.lightgraffiti"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/frei0r_lightgraffiti.xml"
Unknown asset "frei0r.lightgraffiti"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/frei0r_lightgraffiti.xml"
Unknown asset "frei0r.rgbparade"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/frei0r_rgbparade.xml"
Unknown asset "frei0r.scale0tilt"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/frei0r_scale0tilt.xml"
Unknown asset "frei0r.vectorscope"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/frei0r_vectorscope.xml"
Unknown asset "gpstext"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/gpstext.xml"
Unknown asset "movit.unsharp_mask"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/movit_unsharp_mask.xml"
Unknown asset "region"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/region.xml"
Unknown asset "timewarp"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/speed.xml"
Unknown asset "opencv.tracker"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/tracker.xml"
Unknown asset "opencv.tracker"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/tracker.xml"
Unknown asset "typewriter"
==== PARSING ABORTED FOR:  "/nix/store/7azsbxmapfqlx80bq1njs2y5j0qhngbl-kdenlive-21.08.3/share/kdenlive/effects/typewriter.xml"
Unknown asset "region"
QXcbIntegration: Cannot create platform offscreen surface, neither GLX nor EGL are enabled
QXcbIntegration: Cannot create platform offscreen surface, neither GLX nor EGL are enabled
QQmlEngine::setContextForObject(): Object already has a QQmlContext
QObject::disconnect: Unexpected nullptr parameter
QObject::disconnect: Unexpected nullptr parameter
QObject::disconnect: Unexpected nullptr parameter
QQmlEngine::setContextForObject(): Object already has a QQmlContext
qrc:/qml/timeline.qml:1915:5: QML Connections: Implicitly defined onFoo properties in Connections are deprecated. Use this syntax instead: function onFoo(<arguments>) { ... }
Segmentation fault (Speicherabzug geschrieben)
```
### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.77, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager, musnix, nixos-21.11pre328987.c935f5e0add, nixos-hardware"`
 - channels(turion): `"home-manager, nixpkgs-21.11pre329221.c11d08f0239"`
 - nixpkgs: `/home/turion/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145198
